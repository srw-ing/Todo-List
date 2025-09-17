import 'package:flutter/material.dart';
import 'package:first_exam/model/todo_model.dart';

class SearchController extends ChangeNotifier {
  List<TodoModel> allItem = [];
  List<TodoModel> filterItem = [];
  String searchQuery = '';

  SearchController() {
    filterItem = allItem;
  }

  void setAllItems(List<TodoModel> items) {
    allItem = List<TodoModel>.from(items);
    filterItem = List<TodoModel>.from(items);
    notifyListeners();
  }

  void filteredItem(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      filterItem = List<TodoModel>.from(allItem);
      notifyListeners();
      return;
    }
    filterItem = allItem.where((todo) {
      final inTitle = todo.userTodoListTitle.toLowerCase().contains(normalized);
      final inDesc = todo.userTodoListDesc.toLowerCase().contains(normalized);
      return inTitle || inDesc;
    }).toList();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }
}
