import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/labels/mb_checkout_tile_value.dart';
import 'package:my_boxy_ds/components/labels/mb_cutted_price_label.dart';
import 'package:my_boxy_ds/components/mb_separator.dart';
import 'package:my_boxy_ds/components/tiles/mb_checkout_product_tile.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('mostra nome, detalhe e preço da linha', (tester) async {
    await tester.pumpWidget(_app(const MBCheckoutProductTile(
      title: 'Vela Aromática',
      subtitle: 'Ateliê MyBoxy',
      price: 72.28,
    )));

    expect(find.text('Vela Aromática'), findsOneWidget);
    expect(find.text('Ateliê MyBoxy'), findsOneWidget);
    expect(find.text('72'), findsOneWidget);
    expect(find.text(',28'), findsOneWidget);
    expect(find.byType(MBCuttedPriceLabel), findsNothing);
    expect(find.text('x1'), findsNothing);
  });

  testWidgets('preço original só aparece riscado quando é maior', (tester) async {
    await tester.pumpWidget(_app(const Column(children: [
      MBCheckoutProductTile(title: 'A', price: 50, originalPrice: 80),
      MBCheckoutProductTile(title: 'B', price: 50, originalPrice: 50),
    ])));

    expect(find.byType(MBCuttedPriceLabel), findsOneWidget);
  });

  testWidgets('quantidade acima de 1 mostra o selo', (tester) async {
    await tester.pumpWidget(_app(const MBCheckoutProductTile(title: 'A', price: 20, quantity: 3)));

    expect(find.text('x3'), findsOneWidget);
  });

  testWidgets('isLast tira a linha divisória', (tester) async {
    await tester.pumpWidget(_app(const Column(children: [
      MBCheckoutProductTile(title: 'A', price: 20),
      MBCheckoutProductTile(title: 'B', price: 20, isLast: true),
    ])));

    expect(find.byType(MBSeparator), findsOneWidget);
  });

  testWidgets('valor do resumo usa vírgula e milhar', (tester) async {
    await tester.pumpWidget(_app(const MBCheckoutTileValue(title: 'Total', value: 1234.5)));

    expect(find.text('1.234,50'), findsOneWidget);
  });
}
