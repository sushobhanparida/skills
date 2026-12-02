// Copy to test/ui_snapshots/ after generating lib/theme.dart from tokens-flutter.md.
// This is the exact Pulse showcase fixture. In an existing app, import its
// production widgets instead of defining parallel copies in the test folder.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../lib/theme.dart';
import 'snapshot_harness.dart';

UiTokens tokens(BuildContext context) =>
    Theme.of(context).extension<UiTokens>()!;

class HabitRow extends StatelessWidget {
  const HabitRow({
    super.key,
    this.title = 'Drink water',
    this.subtitle = 'Daily Â· 2 of 3 glasses',
    this.icon = Icons.water_drop_outlined,
  });
  final String title, subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final u = tokens(context);
    return Container(
      padding: EdgeInsets.all(u.space * 2),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(u.radius - 8),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: c.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: c.primary, size: 25),
          ),
          SizedBox(width: u.space * 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: t.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: t.textTheme.bodySmall?.copyWith(color: u.muted),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(
              value: .67,
              strokeWidth: 3,
              color: c.primary,
              backgroundColor: c.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final u = tokens(context);
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.fromLTRB(u.space * 3, 32, u.space * 3, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'PULSE / MONDAY, DEC 02',
                          style: t.textTheme.labelSmall?.copyWith(
                            color: c.primary,
                            letterSpacing: 1.4,
                          ),
                        ),
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: c.primaryContainer,
                          child: Text(
                            'J',
                            style: t.textTheme.labelLarge?.copyWith(
                              color: c.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text('Find your rhythm.', style: t.textTheme.headlineLarge),
                    const SizedBox(height: 8),
                    Text(
                      'Small steps. A little more you.',
                      style: t.textTheme.bodyMedium?.copyWith(color: u.muted),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: c.inverseSurface,
                        borderRadius: BorderRadius.circular(u.radius - 4),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YOUR DAILY MOMENTUM',
                            style: t.textTheme.labelSmall?.copyWith(
                              color: c.secondary,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'A good day\nis taking shape.',
                                      style: t.textTheme.headlineSmall
                                          ?.copyWith(
                                            color: c.onInverseSurface,
                                            fontSize: 23,
                                          ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      '3 of 5 habits complete',
                                      style: t.textTheme.bodySmall?.copyWith(
                                        color: c.onInverseSurface.withValues(
                                          alpha: .65,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 84,
                                height: 84,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox.expand(
                                      child: CircularProgressIndicator(
                                        value: .6,
                                        strokeWidth: 8,
                                        color: c.secondary,
                                        backgroundColor: c.onInverseSurface
                                            .withValues(alpha: .15),
                                        strokeCap: StrokeCap.round,
                                      ),
                                    ),
                                    Text(
                                      '60%',
                                      style: t.textTheme.titleLarge?.copyWith(
                                        color: c.onInverseSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Your habits', style: t.textTheme.titleLarge),
                        TextButton(
                          onPressed: () => openHabitSheet(context),
                          child: const Text('+ Add'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const HabitRow(),
                    const SizedBox(height: 12),
                    const HabitRow(
                      title: 'Step outside',
                      subtitle: 'Daily Â· 15 mindful minutes',
                      icon: Icons.wb_sunny_outlined,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: c.primaryContainer,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              'Today',
                              style: t.textTheme.labelLarge?.copyWith(
                                color: c.primary,
                              ),
                            ),
                          ),
                          Text(
                            'Explore',
                            style: t.textTheme.labelMedium?.copyWith(
                              color: u.muted,
                            ),
                          ),
                          Text(
                            'You',
                            style: t.textTheme.labelMedium?.copyWith(
                              color: u.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void openHabitSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
    barrierColor: const Color(0x90252039),
    builder: (_) => const HabitSheet(),
  );
}

class HabitSheet extends StatefulWidget {
  const HabitSheet({super.key});
  @override
  State<HabitSheet> createState() => _HabitSheetState();
}

class _HabitSheetState extends State<HabitSheet> {
  int rhythm = 0;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final u = tokens(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        12,
        0,
        12,
        12 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Material(
        color: c.surface,
        borderRadius: BorderRadius.circular(u.radius),
        clipBehavior: Clip.antiAlias,
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(u.space * 3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: c.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MAKE IT COUNT',
                              style: t.textTheme.labelSmall?.copyWith(
                                color: c.primary,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Log a habit',
                              style: t.textTheme.headlineMedium,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        tooltip: 'Close',
                        icon: Icon(Icons.close, color: u.muted, size: 20),
                        style: IconButton.styleFrom(
                          backgroundColor: c.surfaceContainerHighest,
                          minimumSize: const Size(44, 44),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A small promise to yourself.',
                    style: t.textTheme.bodyMedium?.copyWith(color: u.muted),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: c.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.water_drop_outlined,
                          color: c.primary,
                          size: 25,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Drink water', style: t.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Hydrate. Reset. Repeat.',
                              style: t.textTheme.bodySmall?.copyWith(
                                color: u.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'HABIT NAME',
                    style: t.textTheme.labelSmall?.copyWith(
                      color: u.muted,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const TextField(
                    decoration: InputDecoration(hintText: 'Name your habit'),
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 24),
                  Text('Your rhythm', style: t.textTheme.titleSmall),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < 3; i++)
                        ChoiceChip(
                          label: Text(['Every day', 'Weekdays', 'Custom'][i]),
                          selected: rhythm == i,
                          onSelected: (_) => setState(() => rhythm = i),
                          showCheckmark: false,
                          backgroundColor: c.surfaceContainerHighest,
                          selectedColor: c.primaryContainer,
                          side: BorderSide.none,
                          labelStyle: t.textTheme.labelMedium?.copyWith(
                            color: rhythm == i ? c.primary : u.muted,
                            fontWeight: rhythm == i
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: () {},
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Log habit'),
                        SizedBox(width: 10),
                        Icon(Icons.add, size: 18),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'A little consistency goes a long way.',
                    textAlign: TextAlign.center,
                    style: t.textTheme.bodySmall?.copyWith(color: u.muted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async => loadAppFonts());
  testWidgets('bottom sheet with entered habit', (tester) async {
    await snapshot(
      tester,
      'habit_sheet',
      theme: pulseTheme(),
      background: const TodayScreen(),
      open: openHabitSheet,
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
      theme: pulseTheme(),
      open: (_) {},
      background: const TodayScreen(),
    );
    expect(tester.takeException(), isNull);
  });
}
