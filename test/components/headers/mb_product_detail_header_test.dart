import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/headers/mb_product_detail_header.dart';

void main() {
  Future<void> pump(WidgetTester tester, {required double width, String? location, String? rating}) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: MBProductDetailHeader(
              title: 'Ateliê Barro Bom com um nome bem comprido',
              location: location,
              rating: rating,
            ),
          ),
        ),
      ),
    ));
  }

  testWidgets('localização longa com nota cabe em largura estreita', (tester) async {
    await pump(tester, width: 144, location: 'São José dos Campos - SP', rating: '4.5');

    expect(tester.takeException(), isNull);
    expect(find.text('4.5'), findsOneWidget);
  });

  testWidgets('sem nota não mostra o separador', (tester) async {
    await pump(tester, width: 300, location: 'Curitiba - PR');

    expect(find.text('Curitiba - PR'), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsNothing);
  });

  testWidgets('sem localização mostra só a nota', (tester) async {
    await pump(tester, width: 300, rating: '4.8');

    expect(find.text('4.8'), findsOneWidget);
    expect(find.textContaining('null'), findsNothing);
  });
}
