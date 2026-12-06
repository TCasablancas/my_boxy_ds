import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/containers/mb_box_rounded_container.dart';

void main() {
  Future<void> pump(WidgetTester tester, {bool hasShadow = false}) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: MBBoxRoundedContainer(hasShadow: hasShadow, child: const Text('Conteúdo')),
      ),
    ));
  }

  testWidgets('renderiza o child uma vez só', (tester) async {
    await pump(tester, hasShadow: true);

    expect(find.text('Conteúdo'), findsOneWidget);
  });

  testWidgets('com sombra usa duas camadas no mesmo container', (tester) async {
    await pump(tester, hasShadow: true);

    final decoration = tester.widget<Container>(find.byType(Container).first).decoration as BoxDecoration;
    expect(decoration.boxShadow, hasLength(2));
  });

  testWidgets('sem sombra não tem boxShadow', (tester) async {
    await pump(tester);

    final decoration = tester.widget<Container>(find.byType(Container).first).decoration as BoxDecoration;
    expect(decoration.boxShadow, isNull);
  });
}
