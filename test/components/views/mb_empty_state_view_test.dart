import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/views/mb_empty_state_view.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) {
    return tester.pumpWidget(MaterialApp(home: Scaffold(body: Center(child: child))));
  }

  testWidgets('mostra título e descrição', (tester) async {
    await pump(
      tester,
      const MBEmptyStateView(
        icon: Icons.receipt_long,
        title: 'Nenhuma movimentação',
        description: 'Suas vendas aparecem aqui.',
      ),
    );

    expect(find.text('Nenhuma movimentação'), findsOneWidget);
    expect(find.text('Suas vendas aparecem aqui.'), findsOneWidget);
    expect(find.byIcon(Icons.receipt_long), findsOneWidget);
  });

  testWidgets('ação chama onAction', (tester) async {
    var taps = 0;
    await pump(
      tester,
      MBEmptyStateView(
        icon: Icons.error_outline,
        title: 'Algo deu errado',
        actionLabel: 'Tentar de novo',
        onAction: () => taps++,
      ),
    );

    await tester.tap(find.text('Tentar de novo'));
    expect(taps, 1);
  });

  testWidgets('sem callback não mostra a ação', (tester) async {
    await pump(
      tester,
      const MBEmptyStateView(icon: Icons.inbox, title: 'Vazio', actionLabel: 'Tentar de novo'),
    );

    expect(find.text('Tentar de novo'), findsNothing);
  });
}
