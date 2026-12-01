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
}
