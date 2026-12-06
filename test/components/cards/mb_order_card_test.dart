import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/cards/mb_order_card.dart';
import 'package:my_boxy_ds/components/labels/mb_price_pill.dart';

void main() {
  Future<void> pump(
    WidgetTester tester, {
    MBOrderStatusTone tone = MBOrderStatusTone.progress,
    double? price = 92.78,
    VoidCallback? onTap,
    double width = 170,
  }) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: MBOrderCard(
              imageUrl: '',
              title: 'Vaso de cerâmica artesanal com alça + 2 itens',
              subtitle: 'Ateliê Barro Bom',
              code: 'Pedido MB-20261205-0001',
              statusLabel: 'Saiu para entrega',
              statusTone: tone,
              price: price,
              onTap: onTap,
            ),
          ),
        ),
      ),
    ));
  }

  Color? tagColor(WidgetTester tester) {
    final container = tester.widget<Container>(find.byKey(const ValueKey('mb-order-card-status')));
    return (container.decoration as BoxDecoration).color;
  }

  testWidgets('mostra status, título, loja, código e preço', (tester) async {
    await pump(tester);

    expect(find.text('Saiu para entrega'), findsOneWidget);
    expect(find.text('Vaso de cerâmica artesanal com alça + 2 itens'), findsOneWidget);
    expect(find.text('Ateliê Barro Bom'), findsOneWidget);
    expect(find.text('Pedido MB-20261205-0001'), findsOneWidget);
    expect(find.byType(MBPricePill), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sem preço não mostra a pílula', (tester) async {
    await pump(tester, price: null);

    expect(find.byType(MBPricePill), findsNothing);
  });

  testWidgets('cor da tag segue o tom do status', (tester) async {
    for (final tone in MBOrderStatusTone.values) {
      await pump(tester, tone: tone);
      expect(tagColor(tester), MBOrderCard.colorsFor(tone).background);
    }
  });

  testWidgets('toque chama onTap', (tester) async {
    var taps = 0;
    await pump(tester, onTap: () => taps++);

    await tester.tap(find.byType(MBOrderCard));

    expect(taps, 1);
  });

  testWidgets('coluna estreita não estoura', (tester) async {
    await pump(tester, width: 150);

    expect(tester.takeException(), isNull);
  });
}
