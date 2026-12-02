import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/buttons/mb_square_selection_btn.dart';

void main() {
  Future<void> pump(WidgetTester tester, {Widget? descriptionIcon, VoidCallback? onPressed}) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 170,
            child: MBSquareSelectionBtn(
              label: 'Entrega com um rótulo bem comprido',
              icon: LucideIcons.truck,
              name: 'Retirada em mãos na loja do centro',
              information: 'Santos - SP, Guarujá - SP, São Vicente - SP',
              description: 'Casa da praia com um nome bem comprido',
              descriptionIcon: descriptionIcon,
              onPressed: onPressed,
            ),
          ),
        ),
      ),
    ));
  }

  testWidgets('long texts are cut with ellipsis instead of overflowing', (tester) async {
    await pump(tester, descriptionIcon: const Icon(LucideIcons.map_pin, size: 12));
    expect(tester.takeException(), isNull);
    expect(find.byIcon(LucideIcons.map_pin), findsOneWidget);
  });

  testWidgets('works without a description icon', (tester) async {
    await pump(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping calls onPressed', (tester) async {
    var pressed = false;
    await pump(tester, onPressed: () => pressed = true);
    await tester.tap(find.text('Casa da praia com um nome bem comprido'));
    await tester.pumpAndSettle();
    expect(pressed, isTrue);
  });
}
