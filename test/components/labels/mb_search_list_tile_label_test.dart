import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/labels/mb_search_list_tile_label.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('sem ícone informado mostra o relógio', (tester) async {
    await tester.pumpWidget(_app(const MBSearchListTileLabel(label: 'vela')));

    expect(find.byIcon(Icons.history), findsOneWidget);
  });

  testWidgets('usa o ícone informado no início', (tester) async {
    await tester.pumpWidget(_app(const MBSearchListTileLabel(label: 'vela', leadingIcon: Icons.search)));

    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byIcon(Icons.history), findsNothing);
  });

  testWidgets('toque chama onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_app(MBSearchListTileLabel(label: 'vela', onTap: () => taps++)));

    await tester.tap(find.text('vela'));

    expect(taps, 1);
  });
}
