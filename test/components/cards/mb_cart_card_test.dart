import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/cards/mb_cart_card.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

void main() {
  late bool tapped;
  late bool optionsOpened;
  late bool removed;
  late List<int> counts;

  Future<void> pump(WidgetTester tester, {int count = 2, bool selected = false, double width = 180, String? badge}) {
    tapped = false;
    optionsOpened = false;
    removed = false;
    counts = [];
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: MBCartCard(
              imageUrl: '',
              title: 'Vela de soja',
              subtitle: 'Bitna Velas',
              description: '2 × R\$ 50,00',
              badge: badge,
              price: 100,
              count: count,
              onCountChanged: counts.add,
              onRemove: () => removed = true,
              isSelected: selected,
              onTap: () => tapped = true,
              onTapOptions: () => optionsOpened = true,
            ),
          ),
        ),
      ),
    ));
  }

  testWidgets('shows the item details', (tester) async {
    await pump(tester, badge: 'Sem estoque');

    expect(find.text('Vela de soja'), findsOneWidget);
    expect(find.text('Bitna Velas'), findsOneWidget);
    expect(find.text('2 × R\$ 50,00'), findsOneWidget);
    expect(find.text('100,00'), findsOneWidget);
    expect(find.text('Sem estoque'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('tapping the card selects, the round button opens the options', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Vela de soja'));
    expect(tapped, isTrue);
    expect(optionsOpened, isFalse);

    await tester.tap(find.byIcon(LucideIcons.ellipsis));
    expect(optionsOpened, isTrue);
  });

  testWidgets('counter changes the quantity and removes at 1', (tester) async {
    await pump(tester);
    await tester.tap(find.byIcon(LucideIcons.plus));
    expect(counts, [3]);
    expect(tapped, isFalse);

    await pump(tester, count: 1);
    await tester.tap(find.byIcon(LucideIcons.trash));
    expect(removed, isTrue);
  });

  testWidgets('selected card has the green border', (tester) async {
    await pump(tester, selected: true);
    await tester.pumpAndSettle();

    final container = tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    final border = (container.decoration! as BoxDecoration).border! as Border;
    expect(border.top.color, AppColors.primaryLight);
  });

  testWidgets('price sits over the photo and the counter goes below, without overflow', (tester) async {
    await pump(tester, width: 340);

    final price = tester.getCenter(find.text('100,00'));
    final counter = tester.getCenter(find.byIcon(LucideIcons.plus));
    final photo = tester.getRect(find.byType(AspectRatio));
    expect(photo.contains(price), isTrue);
    expect(counter.dy, greaterThan(photo.bottom));
    expect(tester.takeException(), isNull);
  });
}
