import 'package:hive_ce/hive.dart';
import 'package:todolist/model/todo.dart';

class HiveBoxes {
  static Box<Todo> getTodos() => Hive.box<Todo>('todos');
}
