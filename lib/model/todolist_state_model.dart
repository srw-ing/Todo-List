import 'package:first_exam/model/todo_model.dart';

class TodolistStateModel {
  final List<TodoModel> todos;
  final bool isLoading;
  final bool hasError;
  final String errorMessage;

  TodolistStateModel({
    required this.todos,
    this.isLoading = true,
    this.hasError = false,
    this.errorMessage = '',
  });

  TodolistStateModel copyWith({
    List<TodoModel>? todos,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
  }) {
    return TodolistStateModel(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
