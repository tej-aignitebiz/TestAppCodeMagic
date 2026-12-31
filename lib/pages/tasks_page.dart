import 'package:flutter/material.dart';

import '../app_state.dart';
import 'task_detail_page.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key, required this.state});

  final AppState state;

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    widget.state.addTask(_controller.text);
    _controller.clear();
  }

  void _open(Task task) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TaskDetailPage(state: widget.state, task: task),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = widget.state.tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _add(),
              decoration: InputDecoration(
                labelText: 'New task',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  tooltip: 'Add task',
                  onPressed: _add,
                ),
              ),
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? const Center(child: Text('No tasks yet. Add one above.'))
                : ListView(
                    children: [
                      for (final task in tasks)
                        ListTile(
                          leading: Checkbox(
                            value: task.done,
                            onChanged: (_) => widget.state.toggleTask(task),
                          ),
                          title: Text(task.title),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _open(task),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
