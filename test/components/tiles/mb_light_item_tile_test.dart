import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/mb_separator.dart';
import 'package:my_boxy_ds/components/tiles/mb_light_item_tile.dart';

void main() {
  testWidgets('handles taps across full available width', (tester) async {
    var tapCount = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: MBLightItemTile(
              label: 'Rolo da câmera',
              icon: Icons.photo_library_outlined,
              actionIcon: Icons.chevron_right,
              onTap: () => tapCount++,
            ),
          ),
        ),
      ),
    );

    final gesture = find.byType(GestureDetector);
    final rect = tester.getRect(gesture);
    await tester.tapAt(Offset(rect.right - 1, rect.center.dy));

    expect(tapCount, 1);
  });

  Future<void> pump(WidgetTester tester, MBLightItemTile tile) => tester.pumpWidget(
        MaterialApp(home: Scaffold(body: Center(child: SizedBox(width: 320, child: tile)))),
      );

  testWidgets('action button taps apart from the tile', (tester) async {
    var edits = 0;
    var taps = 0;
    await pump(
      tester,
      MBLightItemTile(
        label: 'Nome',
        description: 'Ateliê',
        icon: Icons.store,
        actionIcon: Icons.edit,
        actionLabel: 'Editar Nome',
        onTap: () => taps++,
        onActionTap: () => edits++,
      ),
    );

    await tester.tap(find.byIcon(Icons.edit));
    expect((edits, taps), (1, 0));
    expect(find.bySemanticsLabel('Editar Nome'), findsOneWidget);
  });

  testWidgets('long description wraps, and clips when limited', (tester) async {
    final text = 'Velas artesanais de cera de soja ' * 6;
    await pump(tester, MBLightItemTile(label: 'Descrição', description: text, icon: Icons.store));
    expect(tester.takeException(), isNull);
    final full = tester.getSize(find.byType(MBLightItemTile)).height;

    await pump(
      tester,
      MBLightItemTile(label: 'Descrição', description: text, icon: Icons.store, descriptionMaxLines: 2),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MBLightItemTile)).height, lessThan(full));
  });

  testWidgets('draws a separator under the tile only when asked', (tester) async {
    await pump(tester, MBLightItemTile(label: 'Nome', icon: Icons.store));
    expect(find.byType(MBSeparator), findsNothing);

    await pump(tester, MBLightItemTile(label: 'Nome', icon: Icons.store, hasSeparator: true));
    expect(find.byType(MBSeparator), findsOneWidget);
  });

  testWidgets('trailing sits between the text and the action', (tester) async {
    await pump(
      tester,
      MBLightItemTile(
        label: 'Logo',
        icon: Icons.image,
        trailing: const SizedBox.square(key: ValueKey('thumb'), dimension: 40),
        actionIcon: Icons.edit,
        onActionTap: () {},
      ),
    );

    final thumb = tester.getRect(find.byKey(const ValueKey('thumb')));
    expect(thumb.left, greaterThan(tester.getRect(find.text('Logo')).left));
    expect(thumb.right, lessThan(tester.getRect(find.byIcon(Icons.edit)).left));
    expect(tester.takeException(), isNull);
  });
}
