import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/containers/mb_product_price_detail_container.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));

  testWidgets('parcela sai em reais com vírgula e duas casas', (tester) async {
    await pump(
      tester,
      const MBProductPriceDetailContainer(
        mainPrice: 100,
        installments: 1,
        installmentValue: 1107.5,
        rating: 4.5,
        reviews: '12',
      ),
    );

    expect(find.text('ou '), findsOneWidget);
    expect(find.text('R\$'), findsNWidgets(2));
    expect(find.text('1.107,50 '), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('sem valor da parcela não mostra a linha do cartão', (tester) async {
    await pump(tester, const MBProductPriceDetailContainer(mainPrice: 100, installments: 1));

    expect(find.text('no Cartão'), findsNothing);
    expect(find.text('Pagamentos'), findsOneWidget);
  });
}
