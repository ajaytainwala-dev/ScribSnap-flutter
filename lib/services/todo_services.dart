import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todolist/model/todo.dart';
import 'hive_boxes.dart';

class TodoService {
  // Add a new todo
  static Future<void> addTodo(Todo todo) async {
    final box = HiveBoxes.getTodos();
    await box.add(todo);
  }

  // Update all todo's
  static Future<void> updateTodo(
    Todo todo, {
    String? title,
    bool? isDone,
  }) async {
    if (title != null) todo.title = title;
    if (isDone != null) todo.isDone = isDone;
    await todo.save();
  }

  // Delete a todo
  static Future<void> deleteTodo(Todo todo) async {
    await todo.delete();
  }

  static List<Todo> getAllTodos() {
    return HiveBoxes.getTodos().values.toList();
  }

  static Future<void> clearCompletedTodos() async {
    final box = HiveBoxes.getTodos();
    final todos = box.values;
    for (final todo in todos) {
      await todo.delete();
    }
  }

  static Future<void> clearDoneTodos() async {
    final box = HiveBoxes.getTodos();
    final todos = box.values.where((todo) => todo.isDone);
    for (final todo in todos) {
      await todo.delete();
    }
  }

  /// ✅ New method for reactive UI
  static ValueListenable<Box<Todo>> listenTodos() {
    return HiveBoxes.getTodos().listenable();
  }
}
