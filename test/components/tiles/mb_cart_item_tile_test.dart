import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/tiles/mb_cart_item_tile.dart';

void main() {
  testWidgets('animates removal from left to right with fade out', (
    tester,
  ) async {
    var removed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: MBCartItemTile(
          imgUrl: '',
          title: 'Produto',
          price: 10,
          count: 1,
          onCountChanged: (_) {},
          isSelected: false,
          onSelectionChanged: (_) {},
          onRemove: () => removed = true,
        ),
      ),
    );

    await tester.tap(find.byIcon(LucideIcons.trash));
    await tester.pump();

    expect(removed, isFalse);

    await tester.pumpAndSettle();

    expect(removed, isTrue);
  });
}
