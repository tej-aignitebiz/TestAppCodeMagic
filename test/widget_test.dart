import 'package:codemagic_poc/app_state.dart';
import 'package:codemagic_poc/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('add, open, complete and delete a task', (tester) async {
    await tester.pumpWidget(PocApp(state: AppState()));
    expect(find.text('1 of 3 tasks done'), findsOneWidget);

    await tester.tap(find.text('View tasks'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'My task');
    await tester.tap(find.byTooltip('Add task'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('My task'));
    await tester.pumpAndSettle();
    expect(find.text('Status: Open'), findsOneWidget);
    await tester.tap(find.text('Mark as done'));
    await tester.pumpAndSettle();
    expect(find.text('Status: Done'), findsOneWidget);

    await tester.tap(find.text('Delete task'));
    await tester.pumpAndSettle();
    expect(find.text('My task'), findsNothing);
  });

  testWidgets('toggle dark mode and open About', (tester) async {
    final state = AppState();
    await tester.pumpWidget(PocApp(state: state));

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark mode'));
    await tester.pumpAndSettle();
    expect(state.darkMode, isTrue);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Codemagic build'), findsOneWidget);
  });
}
