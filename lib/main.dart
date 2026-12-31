import 'package:flutter/material.dart';

import 'app_state.dart';
import 'pages/home_page.dart';
import 'pages/settings_page.dart';
import 'pages/tasks_page.dart';

void main() => runApp(PocApp(state: AppState()));

class PocApp extends StatelessWidget {
  const PocApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => MaterialApp(
        title: 'Codemagic PoC',
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.dark,
        ),
        themeMode: state.darkMode ? ThemeMode.dark : ThemeMode.light,
        home: MainShell(state: state),
      ),
    );
  }
}

/// Bottom navigation holding the three top-level pages.
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.state});

  final AppState state;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (_index) {
        0 => HomePage(state: widget.state, onOpenTasks: () => _select(1)),
        1 => TasksPage(state: widget.state),
        _ => SettingsPage(state: widget.state),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
