import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/buttons/mb_text_btn.dart';

void main() {
  testWidgets('em largura sem limite, ocupa só o tamanho do texto', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: const [MBTextButton(title: 'Fechar')],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MBTextButton)).width, lessThan(200));
  });

  testWidgets('em largura com limite, continua ocupando a largura toda', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 300,
              child: Column(children: [MBTextButton(title: 'Voltar')]),
            ),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byType(MBTextButton)).width, 300);
  });

  testWidgets('toque chama onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MBTextButton(title: 'Sair', onPressed: () => taps++),
        ),
      ),
    );

    await tester.tap(find.text('Sair'));

    expect(taps, 1);
  });
}
