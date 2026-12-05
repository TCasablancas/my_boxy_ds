import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/containers/mb_main_view.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

void main() {
  testWidgets('cinco atalhos, cada um chama o seu callback e não há carrinho', (tester) async {
    final taps = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: MBSellerBottomMenu(
            onSalesTap: () => taps.add('sales'),
            onWalletTap: () => taps.add('wallet'),
            onAddProductTap: () => taps.add('add'),
            onMessagesTap: () => taps.add('messages'),
            onMenuTap: () => taps.add('menu'),
          ),
        ),
      ),
    ));

    expect(find.byType(MBRoundedIconButton), findsNWidgets(5));
    expect(find.byType(MBFloatingCartButton), findsNothing);

    for (final icon in [
      LucideIcons.receipt_text,
      LucideIcons.wallet,
      LucideIcons.plus,
      LucideIcons.message_square_dot,
      LucideIcons.text_align_justify,
    ]) {
      await tester.tap(find.byIcon(icon));
    }
    expect(taps, ['sales', 'wallet', 'add', 'messages', 'menu']);
    expect(find.bySemanticsLabel('Adicionar produto'), findsOneWidget);
  });

  testWidgets('MBMainView usa o bottomMenu no lugar do menu padrão', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: MBMainView(
        hasAppBar: false,
        bottomMenu: MBSellerBottomMenu(
          onSalesTap: () {},
          onWalletTap: () {},
          onAddProductTap: () {},
          onMessagesTap: () {},
          onMenuTap: () {},
        ),
        child: const SizedBox.expand(),
      ),
    ));

    expect(find.byType(MBSellerBottomMenu), findsOneWidget);
    expect(find.byType(MBBottomFixedMenu), findsNothing);
  });

  testWidgets('MBMainView sem bottomMenu mantém o menu padrão', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: MBMainView(hasAppBar: false, child: SizedBox.expand()),
    ));

    expect(find.byType(MBBottomFixedMenu), findsOneWidget);
    expect(find.byType(MBSellerBottomMenu), findsNothing);
  });
}
