import 'package:flutter/foundation.dart';

class Task {
  Task(this.title, {this.done = false});

  final String title;
  bool done;
}

/// All app data. Kept in memory only, so it resets when the app restarts.
class AppState extends ChangeNotifier {
  final List<Task> tasks = [
    Task('Connect the repository to Codemagic', done: true),
    Task('Run the simulator build'),
    Task('Run the TestFlight build'),
  ];

  bool darkMode = false;

  int get doneCount => tasks.where((task) => task.done).length;

  void addTask(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    tasks.add(Task(trimmed));
    notifyListeners();
  }

  void toggleTask(Task task) {
    task.done = !task.done;
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }

  void setDarkMode(bool value) {
    darkMode = value;
    notifyListeners();
  }
}
