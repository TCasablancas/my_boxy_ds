import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/input/mb_main_input.dart';

void main() {
  testWidgets('autoGrow quebra o texto longo em linhas e ignora quebra manual', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    Future<void> pump({required bool autoGrow}) => tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(width: 180, child: MBMainInput(label: 'Cor', controller: controller, autoGrow: autoGrow)),
            ),
          ),
        ));

    await pump(autoGrow: false);
    final single = tester.getSize(find.byType(MBMainInput)).height;
    await pump(autoGrow: true);
    final empty = tester.getSize(find.byType(MBMainInput)).height;
    expect(empty, closeTo(single, 4));

    await tester.enterText(find.byType(TextField), 'Azul petróleo com\ndetalhes em dourado');
    await tester.pumpAndSettle();
    expect(controller.text, 'Azul petróleo comdetalhes em dourado');
    expect(tester.getSize(find.byType(MBMainInput)).height, greaterThan(empty));
    expect(tester.takeException(), isNull);
  });
}
