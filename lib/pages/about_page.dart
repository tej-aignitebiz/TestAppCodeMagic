import 'package:flutter/material.dart';

/// Shows values passed by codemagic.yaml through --dart-define, so you can
/// confirm which Codemagic build is installed.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const _buildNumber = String.fromEnvironment(
    'CI_BUILD_NUMBER',
    defaultValue: 'local',
  );
  static const _commit = String.fromEnvironment(
    'CI_COMMIT',
    defaultValue: 'local',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        children: const [
          ListTile(title: Text('App'), subtitle: Text('Codemagic PoC')),
          ListTile(
            title: Text('Codemagic build'),
            subtitle: Text(_buildNumber),
          ),
          ListTile(title: Text('Commit'), subtitle: Text(_commit)),
        ],
      ),
    );
  }
}
