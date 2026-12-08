import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/cards/mb_balance_card.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child, {double width = 360}) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(body: Center(child: SizedBox(width: width, child: child))),
    ));
  }

  testWidgets('mostra rótulo, valor formatado e linhas', (tester) async {
    await pump(
      tester,
      const MBBalanceCard(
        label: 'Disponível',
        amountCents: 123456,
        caption: 'Repasse automático e diário',
        lines: [
          MBBalanceCardLine(label: 'A liberar', value: 'R\$ 50,00'),
          MBBalanceCardLine(label: 'Próximo repasse', value: '12/12'),
        ],
      ),
    );

    expect(find.text('Disponível'), findsOneWidget);
    expect(find.text('1.234,56'), findsOneWidget);
    expect(find.text('Repasse automático e diário'), findsOneWidget);
    expect(find.text('A liberar'), findsOneWidget);
    expect(find.text('R\$ 50,00'), findsOneWidget);
    expect(find.text('Próximo repasse'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('valor negativo mostra o sinal', (tester) async {
    await pump(tester, const MBBalanceCard(label: 'Saldo', amountCents: -500));

    expect(find.text('-R\$'), findsOneWidget);
    expect(find.text('5,00'), findsOneWidget);
  });

  testWidgets('ação só aparece com rótulo e callback e chama onAction', (tester) async {
    var taps = 0;
    await pump(
      tester,
      MBBalanceCard(label: 'Saldo', amountCents: 0, actionLabel: 'Ver extrato', onAction: () => taps++),
    );

    await tester.tap(find.text('Ver extrato'));
    expect(taps, 1);

    await pump(tester, const MBBalanceCard(label: 'Saldo', amountCents: 0, actionLabel: 'Ver extrato'));
    expect(find.text('Ver extrato'), findsNothing);
  });

  testWidgets('valor alto em tela estreita não estoura', (tester) async {
    await pump(
      tester,
      const MBBalanceCard(
        label: 'Disponível',
        amountCents: 9999999999,
        lines: [MBBalanceCardLine(label: 'A liberar pela MyBoxy em vendas entregues', value: 'R\$ 99.999,99')],
      ),
      width: 220,
    );

    expect(tester.takeException(), isNull);
  });
}
