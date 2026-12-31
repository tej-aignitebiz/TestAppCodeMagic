import 'package:flutter/material.dart';

import '../app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.state, required this.onOpenTasks});

  final AppState state;
  final VoidCallback onOpenTasks;

  @override
  Widget build(BuildContext context) {
    final total = state.tasks.length;
    final done = state.doneCount;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Codemagic PoC',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text('A small app for testing iOS builds.'),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$done of $total tasks done'),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: total == 0 ? 0 : done / total),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: onOpenTasks, child: const Text('View tasks')),
        ],
      ),
    );
  }
}
