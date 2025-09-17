import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:first_exam/config/api_config.dart';
import 'package:first_exam/model/todo_model.dart';
import 'package:http/http.dart' as http;

class TodoController {
  Future<List<TodoModel>> getTodoList({required int userId}) async {
    try {
      final url = Uri.parse('$api_url/todo_list/$userId');
      final response = await http
          .get(url, headers: api_headers)
          .timeout(Duration(seconds: 3));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final todos = data.map((json) => TodoModel.fromJson(json)).toList();
        return todos;
      } else {
        log('Get todo');
        return [];
      }
    } on SocketException {
      rethrow;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      log('$e');
      return [];
    }
  }

  Future<bool> createOrUpdateTodo({
    required TodoModel todo,
    int? userTodoTypeId,
  }) async {
    try {
      final isUpdate = userTodoTypeId != null;
      final url = Uri.parse(
        isUpdate ? '$api_url/update_todo' : '$api_url/create_todo',
      );

      final body = isUpdate
          ? jsonEncode({
              "user_todo_list_id": todo.userTodoListId,
              "user_todo_list_title": todo.userTodoListTitle,
              "user_todo_list_desc": todo.userTodoListDesc,
              "user_todo_list_completed": todo.userTodoListCompleted,
              "user_id": todo.userId,
              "user_todo_type_id": userTodoTypeId,
            })
          : jsonEncode(todo.toJson());

      final response = await http
          .post(url, headers: api_headers, body: body)
          .timeout(Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      log('Failed: ${response.statusCode}');
      return false;
    } on SocketException {
      rethrow;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      log('Error create/update todo: $e');
      return false;
    }
  }

  Future<bool> deleteTodo({required String todoId}) async {
    try {
      final url = Uri.parse('$api_url/delete_todo/$todoId');
      final response = await http
          .delete(url, headers: api_headers)
          .timeout(Duration(seconds: 10));
      if (response.statusCode == 200) {
        return true;
      }
      log('Delete todo');
      return false;
    } on SocketException {
      rethrow;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      log('$e');
      return false;
    }
  }
}
