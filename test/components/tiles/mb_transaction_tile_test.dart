import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/tiles/mb_transaction_tile.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child, {double width = 360}) {
    return tester.pumpWidget(MaterialApp(
      home: Scaffold(body: Center(child: SizedBox(width: width, child: child))),
    ));
  }

  testWidgets('crédito mostra sinal de mais e o status', (tester) async {
    await pump(
      tester,
      const MBTransactionTile(
        icon: Icons.arrow_downward,
        title: 'Venda MB-20261205-0001',
        subtitle: '05/12',
        statusLabel: 'Recebido',
        amountCents: 9278,
        tone: MBTransactionTone.credit,
      ),
    );

    expect(find.text('Venda MB-20261205-0001'), findsOneWidget);
    expect(find.text('05/12'), findsOneWidget);
    expect(find.text('Recebido'), findsOneWidget);
    expect(find.text('+ R\$ 92,78'), findsOneWidget);
  });

  testWidgets('débito mostra sinal de menos', (tester) async {
    await pump(
      tester,
      const MBTransactionTile(
        icon: Icons.account_balance,
        title: 'Repasse para o banco',
        amountCents: -150000,
        tone: MBTransactionTone.debit,
      ),
    );

    expect(find.text('- R\$ 1.500,00'), findsOneWidget);
  });

  testWidgets('falha risca o valor', (tester) async {
    await pump(
      tester,
      const MBTransactionTile(
        icon: Icons.error_outline,
        title: 'Repasse falhou',
        amountCents: -1000,
        tone: MBTransactionTone.failed,
      ),
    );

    final text = tester.widget<Text>(find.text('- R\$ 10,00'));
    expect(text.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('chama onTap', (tester) async {
    var taps = 0;
    await pump(
      tester,
      MBTransactionTile(icon: Icons.receipt, title: 'Pagamento', amountCents: 100, onTap: () => taps++),
    );

    await tester.tap(find.byType(MBTransactionTile));
    expect(taps, 1);
  });

  testWidgets('título longo em tela estreita não estoura', (tester) async {
    await pump(
      tester,
      const MBTransactionTile(
        icon: Icons.receipt,
        title: 'Venda de vaso de cerâmica artesanal com alça e mais dois itens',
        subtitle: 'Ateliê Barro Bom e Loja da Esquina do Bairro',
        statusLabel: 'A caminho',
        amountCents: 9999999,
      ),
      width: 240,
    );

    expect(tester.takeException(), isNull);
  });
}
