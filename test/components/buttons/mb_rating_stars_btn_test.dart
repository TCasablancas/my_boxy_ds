import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/buttons/mb_rating_stars_btn.dart';

void main() {
  Future<List<int>> pump(WidgetTester tester, {int rating = 0, bool enabled = true, bool reduceMotion = false, double? width}) async {
    final selected = <int>[];
    var current = rating;
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        home: Center(
          child: SizedBox(
            width: width,
            child: StatefulBuilder(
              builder: (context, setState) => MBRatingStarsButton(
                rating: current,
                onChanged: enabled
                    ? (value) {
                        selected.add(value);
                        setState(() => current = value);
                      }
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
    return selected;
  }

  List<double> fills(WidgetTester tester) => tester
      .widgetList<Align>(find.descendant(of: find.byType(MBRatingStarsButton), matching: find.byType(Align)))
      .map((align) => align.widthFactor!)
      .toList();

  Finder star(int number) => find.bySemanticsLabel(number == 1 ? '1 estrela' : '$number estrelas');

  testWidgets('fills the stars in sequence up to the tapped one', (tester) async {
    final selected = await pump(tester);

    await tester.tap(star(4));
    await tester.pump();
    expect(selected, [4]);
    expect(fills(tester), [0, 0, 0, 0, 0]);

    await tester.pump(const Duration(milliseconds: 320));
    final middle = fills(tester);
    expect(middle[0], 1);
    expect(middle[1], closeTo(1, 0.05));
    expect(middle[3], 0);

    await tester.pumpAndSettle();
    expect(fills(tester), [1, 1, 1, 1, 0]);
  });

  testWidgets('empties back when a lower rating is tapped', (tester) async {
    await pump(tester, rating: 5);
    expect(fills(tester), [1, 1, 1, 1, 1]);

    await tester.tap(star(2));
    await tester.pumpAndSettle();

    expect(fills(tester), [1, 1, 0, 0, 0]);
  });

  testWidgets('changing the choice midway ends on the last tapped star', (tester) async {
    final selected = await pump(tester);

    await tester.tap(star(5));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(star(2));
    await tester.pumpAndSettle();

    expect(selected, [5, 2]);
    expect(fills(tester), [1, 1, 0, 0, 0]);
  });

  testWidgets('does nothing when disabled', (tester) async {
    await pump(tester, rating: 3, enabled: false);

    await tester.tap(star(5));
    await tester.pumpAndSettle();

    expect(fills(tester), [1, 1, 1, 0, 0]);
  });

  testWidgets('skips the animation when reduced motion is on', (tester) async {
    await pump(tester, reduceMotion: true);

    await tester.tap(star(3));
    await tester.pump();

    expect(fills(tester), [1, 1, 1, 0, 0]);
  });

  testWidgets('shrinks in narrow spaces without overflowing', (tester) async {
    await pump(tester, width: 160);

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MBRatingStarsButton)).width, lessThanOrEqualTo(160));
  });
}
