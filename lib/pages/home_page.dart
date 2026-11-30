import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _showAddDialog() {
    final controller = TextEditingController();

    void submit() {
      final text = controller.text.trim();
      if (text.isEmpty) return;
      final task = Task(todo: text, timestamp: DateTime.now());
      Hive.box('tasks').add(task.toMap());
      Navigator.pop(context);
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('New task'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'What to do?'),
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: submit,
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder<Box>(
        valueListenable: Hive.box('tasks').listenable(),
        builder: (context, box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('No tasks yet'));
          }
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final rawData = box.getAt(index);
              if (rawData is! Map) return const SizedBox.shrink();
              final task = Task.fromMap(rawData);
              return ListTile(
                title: Text(
                  task.todo,
                  style: TextStyle(
                    decoration: task.done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  task.timestamp.toString().length >= 16
                      ? task.timestamp.toString().substring(0, 16)
                      : task.timestamp.toString(),
                ),
                trailing: Icon(
                  task.done ? Icons.check_box : Icons.check_box_outline_blank,
                  color: task.done ? Theme.of(context).colorScheme.primary : null,
                ),
                onTap: () {
                  task.done = !task.done;
                  box.putAt(index, task.toMap());
                },
                onLongPress: () {
                  box.deleteAt(index);
                },
              );
            },
          );
        },
      ),
    );
  }
}
