import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/containers/mb_main_view.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

Widget _host(Widget menu) => MaterialApp(
      home: Scaffold(body: Align(alignment: Alignment.bottomCenter, child: menu)),
    );

List<IconData> _icons(WidgetTester tester, String block) => tester
    .widgetList<Icon>(find.descendant(of: find.byKey(ValueKey('mb-bottom-menu-$block')), matching: find.byType(Icon)))
    .map((icon) => icon.icon!)
    .toList();

void main() {
  testWidgets('vendedor: auxiliares à esquerda e principais à direita, cada um com o seu callback', (tester) async {
    final taps = <String>[];
    await tester.pumpWidget(_host(MBSellerBottomMenu(
      onSalesTap: () => taps.add('sales'),
      onWalletTap: () => taps.add('wallet'),
      onAddProductTap: () => taps.add('add'),
      onMessagesTap: () => taps.add('chat'),
      onMenuTap: () => taps.add('menu'),
    )));

    expect(_icons(tester, 'leading'), [LucideIcons.receipt_text, LucideIcons.message_square_dot, LucideIcons.text_align_justify]);
    expect(_icons(tester, 'trailing'), [LucideIcons.wallet, LucideIcons.plus]);
    expect(
      tester.getCenter(find.byIcon(LucideIcons.text_align_justify)).dx,
      lessThan(tester.getCenter(find.byIcon(LucideIcons.wallet)).dx),
    );
    expect(find.byType(MBFloatingCartButton), findsNothing);

    for (final label in ['Minhas vendas', 'Notificações', 'Menu', 'Minha carteira', 'Novo produto']) {
      await tester.tap(find.bySemanticsLabel(label));
    }
    expect(taps, ['sales', 'chat', 'menu', 'wallet', 'add']);
    expect(find.bySemanticsLabel('Novo produto'), findsOneWidget);
  });

  testWidgets('vendedor sem carteira: o botão não aparece', (tester) async {
    await tester.pumpWidget(_host(MBSellerBottomMenu(
      onSalesTap: () {},
      onAddProductTap: () {},
      onMessagesTap: () {},
      onMenuTap: () {},
    )));

    expect(_icons(tester, 'trailing'), [LucideIcons.plus]);
    expect(find.bySemanticsLabel('Minha carteira'), findsNothing);
  });

  testWidgets('usuário: compras, chats e menu à esquerda; loja e carrinho à direita', (tester) async {
    final taps = <String>[];
    await tester.pumpWidget(_host(MBBottomFixedMenu(
      onOrdersTap: () => taps.add('orders'),
      onChatTap: () => taps.add('chat'),
      onMenuTap: () => taps.add('menu'),
      onStoreTap: () => taps.add('store'),
      onCartTap: () => taps.add('cart'),
      cartItemsCount: 2,
    )));

    expect(_icons(tester, 'leading'), [LucideIcons.package_check, LucideIcons.message_square_dot, LucideIcons.text_align_justify]);
    expect(_icons(tester, 'trailing').first, LucideIcons.store);
    expect(find.descendant(of: find.byKey(const ValueKey('mb-bottom-menu-trailing')), matching: find.byType(MBFloatingCartButton)), findsOneWidget);

    for (final label in ['Minhas compras', 'Notificações', 'Menu', 'Loja']) {
      await tester.tap(find.bySemanticsLabel(label));
    }
    await tester.tap(find.byType(MBFloatingCartButton));
    expect(taps, ['orders', 'chat', 'menu', 'store', 'cart']);
  });

  testWidgets('fundo some no topo: gradiente começa transparente e o blur cresce em faixas contíguas', (tester) async {
    await tester.pumpWidget(_host(const MBBottomFixedMenu()));

    final bar = tester.getRect(find.byType(MBBottomMenuBar));
    final blurs = find.byType(BackdropFilter);
    expect(blurs, findsNWidgets(3));
    final rects = [for (var i = 0; i < 3; i++) tester.getRect(blurs.at(i))];
    final sigmas = [
      for (var i = 0; i < 3; i++) tester.widget<BackdropFilter>(blurs.at(i)).filter.toString(),
    ];
    expect(rects.first.top, greaterThan(bar.top));
    expect(rects.last.bottom, bar.bottom);
    for (var i = 1; i < 3; i++) {
      expect(rects[i].top, rects[i - 1].bottom);
    }
    expect(sigmas.toSet().length, 3);

    final box = tester.widget<DecoratedBox>(
      find.descendant(of: find.byType(MBBottomMenuBar), matching: find.byType(DecoratedBox)).first,
    );
    final gradient = (box.decoration as BoxDecoration).gradient! as LinearGradient;
    expect(gradient.colors.first.a, 0);
    expect(gradient.colors.last.a, greaterThan(0.8));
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

  testWidgets('MBMainView repassa os callbacks do menu padrão', (tester) async {
    final taps = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: MBMainView(
        hasAppBar: false,
        onOrdersTap: () => taps.add('orders'),
        onChatTap: () => taps.add('chat'),
        onStoreTap: () => taps.add('store'),
        child: const SizedBox.expand(),
      ),
    ));

    expect(find.byType(MBSellerBottomMenu), findsNothing);
    for (final label in ['Minhas compras', 'Notificações', 'Loja']) {
      await tester.tap(find.bySemanticsLabel(label));
    }
    expect(taps, ['orders', 'chat', 'store']);
  });

  group('barra de navegação do sistema', () {
    Future<double> gapBelowButtons(WidgetTester tester, double systemBar) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(400, 800);
      tester.view.padding = FakeViewPadding(bottom: systemBar);
      tester.view.viewPadding = FakeViewPadding(bottom: systemBar);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        home: MBMainView(hasAppBar: false, child: const SizedBox.expand()),
      ));
      expect(tester.getRect(find.byType(MBBottomMenuBar)).bottom, 800);
      return 800 - tester.getRect(find.byKey(const ValueKey('mb-bottom-menu-leading'))).bottom;
    }

    testWidgets('Android com botões fixos: menu sobe a altura da barra', (tester) async {
      final base = await gapBelowButtons(tester, 0);
      expect(base, greaterThanOrEqualTo(AppSizes.medium));
      expect(await gapBelowButtons(tester, 48), base + 48);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('Android com gestos: menu não muda', (tester) async {
      expect(await gapBelowButtons(tester, 24), await gapBelowButtons(tester, 0));
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('iOS: menu não muda', (tester) async {
      expect(await gapBelowButtons(tester, 48), await gapBelowButtons(tester, 0));
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  });

  testWidgets('número de notificações aparece nos dois menus, até 99+', (tester) async {
    Widget seller(int count) => MBSellerBottomMenu(
          onSalesTap: () {},
          onAddProductTap: () {},
          onMessagesTap: () {},
          onMenuTap: () {},
          notificationsCount: count,
        );
    await tester.pumpWidget(_host(seller(0)));
    expect(find.bySemanticsLabel('Notificações'), findsOneWidget);
    expect(find.text('0'), findsNothing);

    await tester.pumpWidget(_host(seller(3)));
    expect(find.text('3'), findsOneWidget);
    expect(find.bySemanticsLabel('Notificações, 3'), findsOneWidget);

    var taps = 0;
    await tester.pumpWidget(_host(MBBottomFixedMenu(notificationsCount: 120, onChatTap: () => taps++)));
    expect(find.text('99+'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Notificações, 99+'));
    expect(taps, 1);
  });
}
