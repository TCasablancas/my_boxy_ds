import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/selectors/mb_main_switch.dart';
import 'package:my_boxy_ds/components/selectors/mb_toggle_switch.dart';

void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('reports inverted value when tapped', (tester) async {
    bool? changed;

    await tester.pumpWidget(
      host(
        MBMainSwitch(
          title: 'Aceita Pix',
          description: 'Mostra no checkout',
          value: false,
          onChanged: (value) => changed = value,
        ),
      ),
    );

    expect(find.text('Aceita Pix'), findsOneWidget);
    expect(find.text('Mostra no checkout'), findsOneWidget);

    await tester.tap(find.byType(MBToggleSwitch));
    expect(changed, isTrue);
  });

  testWidgets('ignores taps when disabled', (tester) async {
    await tester.pumpWidget(
      host(const MBMainSwitch(title: 'Aceita Pix', value: true)),
    );

    await tester.tap(find.byType(MBToggleSwitch));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('fades between active and inactive icons', (tester) async {
    Widget toggle(bool value) => host(
      Center(
        child: MBToggleSwitch(
          value: value,
          onChanged: (_) {},
          activeIcon: Icons.light_mode,
          inactiveIcon: Icons.dark_mode,
        ),
      ),
    );

    double opacityOf(IconData icon) => tester
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.byIcon(icon),
            matching: find.byType(AnimatedOpacity),
          ).first,
        )
        .opacity;

    await tester.pumpWidget(toggle(false));
    expect(opacityOf(Icons.dark_mode), 1);
    expect(opacityOf(Icons.light_mode), 0);

    await tester.pumpWidget(toggle(true));
    await tester.pumpAndSettle();
    expect(opacityOf(Icons.dark_mode), 0);
    expect(opacityOf(Icons.light_mode), 1);

    final align = tester.widget<AnimatedAlign>(find.byType(AnimatedAlign));
    expect(align.alignment, Alignment.centerRight);
  });
}
