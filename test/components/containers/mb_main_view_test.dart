import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/containers/mb_main_view.dart';

void main() {
  Future<void> pump(WidgetTester tester, MBMainView view) => tester.pumpWidget(MaterialApp(home: view));

  Widget list() => Builder(
    builder: (context) => ListView(
      padding: EdgeInsets.only(top: MBMainView.topInset(context)),
      children: [for (var i = 0; i < 40; i++) SizedBox(height: 60, child: Text('item $i'))],
    ),
  );

  double blurOpacity(WidgetTester tester) =>
      tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('mb-title-bar-blur'))).opacity;

  testWidgets('view com título liga o blur em camadas ao rolar', (tester) async {
    await pump(tester, MBMainView(viewTitle: 'Dados', hasBottomMenu: false, child: list()));

    expect(blurOpacity(tester), 0);
    expect(find.byType(BackdropFilter), findsNWidgets(3));

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(blurOpacity(tester), 1);

    await tester.drag(find.byType(ListView), const Offset(0, 600));
    await tester.pumpAndSettle();
    expect(blurOpacity(tester), 0);
  });

  testWidgets('conteúdo começa abaixo da barra e corre por trás dela', (tester) async {
    await pump(
      tester,
      MBMainView(viewTitle: 'Dados', hasBottomMenu: false, extendBodyBehindTitleBar: true, child: list()),
    );

    final bar = tester.getBottomLeft(find.byType(AppBar)).dy;
    expect(tester.getTopLeft(find.text('item 0')).dy, moreOrLessEquals(bar));
    expect(tester.getTopLeft(find.byType(ListView)).dy, 0);
  });

  testWidgets('sem título e sem blurAppBarOnScroll não há blur', (tester) async {
    await pump(tester, MBMainView(hasBottomMenu: false, child: list()));

    expect(find.byKey(const ValueKey('mb-title-bar-blur')), findsNothing);
    expect(tester.getTopLeft(find.byType(ListView)).dy, greaterThan(0));
  });

  testWidgets('sem extendBodyBehindTitleBar o conteúdo fica abaixo da barra', (tester) async {
    await pump(tester, MBMainView(viewTitle: 'Dados', hasBottomMenu: false, child: const SizedBox.expand()));

    expect(tester.getTopLeft(find.byType(SizedBox).last).dy, greaterThan(0));
  });

  testWidgets('com header o conteúdo continua abaixo da barra', (tester) async {
    await pump(
      tester,
      MBMainView(
        viewTitle: 'Dados',
        hasBottomMenu: false,
        extendBodyBehindTitleBar: true,
        header: const SizedBox(height: 10),
        child: list(),
      ),
    );

    expect(tester.getTopLeft(find.byType(ListView)).dy, greaterThan(0));
  });
}
