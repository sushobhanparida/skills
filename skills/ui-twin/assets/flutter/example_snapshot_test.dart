import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'snapshot_harness.dart';

// Replace with the production theme and production widgets in a real app.
// Register Inter 400/500/600/700 in pubspec.yaml before running this example.
ThemeData exampleTheme() => ThemeData(
  useMaterial3: true,
  fontFamily: 'Inter',
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff436850)),
  scaffoldBackgroundColor: const Color(0xfff5f6f0),
);

class HabitRow extends StatelessWidget {
  const HabitRow({super.key});
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
    minVerticalPadding: 16,
    leading: const CircleAvatar(child: Icon(Icons.water_drop_outlined)),
    title: Text('Drink water', style: Theme.of(context).textTheme.titleMedium),
    subtitle: Text(
      'A small step, every day',
      style: Theme.of(context).textTheme.bodyMedium,
    ),
    trailing: const Icon(Icons.check_circle_outline),
  );
}

class HabitSheet extends StatelessWidget {
  const HabitSheet({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Log a habit',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              IconButton(
                tooltip: 'Close',
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Every small step counts.'),
          const SizedBox(height: 24),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Habit',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: () {}, child: const Text('Save habit')),
        ],
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async => loadAppFonts());
  testWidgets('bottom sheet with entered habit', (tester) async {
    await snapshot(
      tester,
      'habit_sheet',
      theme: exampleTheme(),
      background: const SafeArea(child: HabitRow()),
      open: (context) {
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => const HabitSheet(),
        );
      },
      interact: (tester) async {
        await tester.enterText(find.byType(TextField), 'Drink water');
        FocusManager.instance.primaryFocus?.unfocus();
      },
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('list row', (tester) async {
    await snapshot(
      tester,
      'habit_row',
      theme: exampleTheme(),
      open: (_) {},
      background: const SafeArea(child: Column(children: [HabitRow()])),
    );
    expect(tester.takeException(), isNull);
  });
}
