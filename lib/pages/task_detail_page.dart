import 'package:flutter/material.dart';

import '../app_state.dart';

class TaskDetailPage extends StatelessWidget {
  const TaskDetailPage({super.key, required this.state, required this.task});

  final AppState state;
  final Task task;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task details')),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(task.done ? 'Status: Done' : 'Status: Open'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => state.toggleTask(task),
              child: Text(task.done ? 'Mark as open' : 'Mark as done'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                state.deleteTask(task);
                Navigator.of(context).pop();
              },
              child: const Text('Delete task'),
            ),
          ],
        ),
      ),
    );
  }
}
