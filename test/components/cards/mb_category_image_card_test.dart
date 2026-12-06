import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/cards/mb_category_image_card.dart';

final _pixel = MemoryImage(
  Uint8List.fromList(const [
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
    0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
    0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
    0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0xF8, 0xCF, 0xC0, 0xF0,
    0x1F, 0x00, 0x05, 0x00, 0x01, 0xFF, 0x89, 0x99, 0x3D, 0x1D, 0x00, 0x00,
    0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
  ]),
);

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('mostra o título', (tester) async {
    await tester.pumpWidget(
      _wrap(MBCategoryImageCard(title: 'Cerâmica', image: _pixel, size: 112)),
    );

    expect(find.text('Cerâmica'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('chama onTap ao tocar', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      _wrap(
        MBCategoryImageCard(
          title: 'Cerâmica',
          image: _pixel,
          size: 112,
          onTap: () => tapped = true,
        ),
      ),
    );

    await tester.tap(find.byType(MBCategoryImageCard));

    expect(tapped, isTrue);
  });

  testWidgets('selecionado mostra o check', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MBCategoryImageCard(
          title: 'Cerâmica',
          image: _pixel,
          size: 112,
          isSelected: true,
        ),
      ),
    );

    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('não selecionado não mostra o check', (tester) async {
    await tester.pumpWidget(
      _wrap(MBCategoryImageCard(title: 'Cerâmica', image: _pixel, size: 112)),
    );

    expect(find.byIcon(Icons.check), findsNothing);
  });

  testWidgets('com size fica 112 de largura e 25% mais alto', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Center(
          child: MBCategoryImageCard(title: 'Cerâmica', image: _pixel, size: 112),
        ),
      ),
    );

    expect(tester.getSize(find.byType(MBCategoryImageCard)), const Size(112, 140));
  });

  testWidgets('sem size ocupa a largura e fica 25% mais alto', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Center(
          child: SizedBox(
            width: 100,
            child: MBCategoryImageCard(title: 'Cerâmica', image: _pixel),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byType(MBCategoryImageCard)), const Size(100, 125));
  });

  testWidgets('grade de 3 colunas em tela 320x640 sem exceção', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _wrap(
        GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          padding: const EdgeInsets.all(16),
          children: List.generate(
            9,
            (i) => MBCategoryImageCard(
              title: 'Artesanato em madeira e decoração rústica $i',
              image: _pixel,
              isSelected: i.isEven,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(MBCategoryImageCard), findsNWidgets(9));
    expect(tester.takeException(), isNull);
  });
}
