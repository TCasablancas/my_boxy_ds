import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/counter/mb_main_counter.dart';

void main() {
  testWidgets('animates count changes with a rolling transition', (tester) async {
    var count = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return MBMainCounter(
              count: count,
              onChanged: (value) => setState(() => count = value),
            );
          },
        ),
      ),
    );

    await tester.tap(find.byIcon(LucideIcons.plus));
    await tester.pump();

    expect(find.text('2'), findsOneWidget);
    expect(find.byType(AnimatedSwitcher), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 280));
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('shows trash at 1 only when onRemove is provided', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MBMainCounter(count: 1, onChanged: (_) {}, onRemove: () {}),
      ),
    );

    expect(find.byIcon(LucideIcons.trash), findsOneWidget);
    expect(find.byIcon(LucideIcons.minus), findsNothing);
  });

  testWidgets('decrements from 1 to 0 when onRemove is not provided', (tester) async {
    var count = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => MBMainCounter(
            count: count,
            onChanged: (value) => setState(() => count = value),
          ),
        ),
      ),
    );

    expect(find.byIcon(LucideIcons.trash), findsNothing);

    await tester.tap(find.byIcon(LucideIcons.minus));
    await tester.pumpAndSettle();

    expect(count, 0);
    expect(find.text('0'), findsOneWidget);
  });
}
