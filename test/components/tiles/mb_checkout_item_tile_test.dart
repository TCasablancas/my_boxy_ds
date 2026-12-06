import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/tiles/mb_checkout_item_tile.dart';

void main() {
  testWidgets('wraps long label and description within the available width', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 240,
              child: MBCheckoutItemTile(
                icon: Icons.place_outlined,
                label: 'Casa da praia com um nome bem comprido para testar',
                description: 'Rua das Palmeiras Imperiais, 1234, apartamento 56, Jardim Botânico, Rio de Janeiro - RJ',
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MBCheckoutItemTile)).width, lessThanOrEqualTo(240));
  });
}
