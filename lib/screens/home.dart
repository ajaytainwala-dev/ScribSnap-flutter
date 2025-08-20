import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:todolist/model/todo.dart';
import 'package:todolist/services/todo_services.dart';
import 'package:todolist/widgets/todo_tile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.trim().isEmpty) return;

    final todo = Todo(title: _controller.text, isDone: false);
    TodoService.addTodo(todo);

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 30, 37, 72),
      appBar: _appBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // ✅ Input Row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    autocorrect: true,
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Add tasks...',
                      hintStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white12,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: _addTask,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),

            // ✅ Reactive Todo List
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: TodoService.listenTodos(),
                builder: (context, Box<Todo> box, _) {
                  final todos = box.values.toList();

                  if (todos.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.list, size: 64, color: Colors.white70),
                          SizedBox(height: 16.0),
                          Text(
                            "No tasks yet. Add one!",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return TodoTile(
                        title: todo.title,
                        isDone: todo.isDone,
                        onToggle: (value) =>
                            TodoService.updateTodo(todo, isDone: value),
                        onDelete: () => {
                          TodoService.deleteTodo(todo),
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.redAccent,
                              content: Text(
                                "Task deleted",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        },
                        onEdit: () {
                          final controller = TextEditingController(
                            text: todo.title,
                          );

                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              backgroundColor: const Color.fromARGB(
                                255,
                                40,
                                48,
                                90,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              title: const Text(
                                "Edit Task",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              content: TextField(
                                controller: controller,
                                autofocus: true,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: "Edit your task...",
                                  hintStyle: const TextStyle(
                                    color: Colors.white54,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white12,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text(
                                    "Cancel",
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  onPressed: () {
                                    TodoService.updateTodo(
                                      todo,
                                      title: controller.text,
                                    );
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    "Save",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

AppBar _appBar() {
  return AppBar(
    toolbarHeight: 150,
    title: SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.flash_on,
                  size: 50,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Today\'s Tasks 👀',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    ValueListenableBuilder(
                      valueListenable: TodoService.listenTodos(),
                      builder: (context, Box<Todo> box, _) {
                        final todos = box.values.toList();
                        final total = todos.length;
                        final completed = todos.where((t) => t.isDone).length;
                        if (total == 0) {
                          return const Text(
                            'No tasks yet. Add one!',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          );
                        }
                        return Text(
                          '$completed out of $total tasks completed',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          ValueListenableBuilder(
            valueListenable: TodoService.listenTodos(),
            builder: (context, Box<Todo> box, _) {
              final todos = box.values.toList();
              final total = todos.length;
              final completed = todos.where((t) => t.isDone).length;

              final progress = total == 0 ? 0.0 : completed / total;
              final percentText = "${(progress * 100).toStringAsFixed(0)}%";

              return Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                      value: progress,
                      backgroundColor: Colors.white24,
                      color: Colors.green,
                      minHeight: 8.0,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    percentText,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    ),
    backgroundColor: const Color.fromARGB(255, 30, 37, 72),
  );
}
