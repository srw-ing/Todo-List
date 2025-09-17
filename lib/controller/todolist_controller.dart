import 'package:first_exam/model/todolist_state_model.dart';
import 'package:first_exam/controller/todo_controller.dart';
import 'auth_controller.dart';
import 'package:flutter/material.dart';

class TodolistController extends ChangeNotifier {
  TodolistStateModel state = TodolistStateModel(todos: []);
  final TodoController todoController = TodoController();

  Future<void> loadTodos() async {
    state = state.copyWith(isLoading: true, hasError: false);
    notifyListeners();

    try {
      final userData = await AuthService.getUserData();
      final userId = (userData?['user_id']);

      if (userId == null) {
        state = state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: 'User ID is empty',
        );
        notifyListeners();
        return;
      }

      final fetched = await todoController.getTodoList(userId: userId);
      fetched.sort((a, b) => b.userTodoListId.compareTo(a.userTodoListId));

      state = state.copyWith(todos: fetched, isLoading: false, hasError: false);
      notifyListeners();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        isLoading: false,
        errorMessage: e.toString(),
      );
      notifyListeners();
    }
  }

  Future<void> refreshTodos() async {
    await loadTodos();
  }
}
