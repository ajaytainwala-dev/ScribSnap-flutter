import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatelessWidget {
  final String title;
  final bool isDone;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TodoTile({
    super.key,
    required this.title,
    required this.isDone,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(title),

      endActionPane: ActionPane(
        extentRatio: 0.65,
        openThreshold: 0.5,
        motion: const ScrollMotion(),
        children: [
          const SizedBox(width: 8),
          SlidableAction(
            spacing: 2,
            onPressed: (_) => onEdit(),
            backgroundColor: Colors.yellow,
            foregroundColor: Colors.black,
            icon: Icons.edit,
            autoClose: true,
            label: 'Edit',
            borderRadius: BorderRadius.circular(12),
          ),
          const SizedBox(width: 8),
          SlidableAction(
            spacing: 2,
            onPressed: (_) => onDelete(),
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
            borderRadius: BorderRadius.circular(12),
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        decoration: BoxDecoration(
          color: Colors.white12,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          minVerticalPadding: 16.0,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 8.0,
          ),
          leading: Transform.scale(
            scale: 1.4, // Increase the scale factor as needed
            child: Checkbox(
              value: isDone,
              onChanged: onToggle,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.0),
              ),
              checkColor: Colors.white,
              activeColor: Colors.blueAccent,
              side: const BorderSide(color: Colors.white, width: 2),
              fillColor: MaterialStateProperty.resolveWith<Color?>((
                Set<MaterialState> states,
              ) {
                return const Color.fromARGB(255, 30, 37, 72);
              }),
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
              decoration: isDone ? TextDecoration.lineThrough : null,
              decorationColor: Colors.white70,
              decorationThickness: 2,
            ),
          ),
        ),
      ),
    );
  }
}
