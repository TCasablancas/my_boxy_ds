import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/cards/mb_comment_product_card.dart';

void main() {
  testWidgets('mostra alias, nota, fotos e curtidas recebidos', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: MBCommentProductCard(
          userName: 'Ana S.',
          userAlias: 'ana.ceramica',
          createdAt: '2 dias atrás',
          imageUrl: '',
          commentText: 'Lindo!',
          rating: '5',
          photosCount: 3,
          likesCount: 12,
        ),
      ),
    ));

    expect(find.text('ana.ceramica'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
  });

  Future<void> pump(WidgetTester tester, {String? title, String text = 'Chegou rápido', int? maxLines = 2}) =>
      tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: MBCommentProductCard(
            userName: 'Ana S.',
            createdAt: 'hoje',
            imageUrl: '',
            commentTitle: title,
            commentText: text,
            maxLines: maxLines,
          ),
        ),
      ));

  testWidgets('título aparece acima da mensagem', (tester) async {
    await pump(tester, title: 'Lindo');

    expect(
      tester.getBottomLeft(find.text('Lindo')).dy,
      lessThanOrEqualTo(tester.getTopLeft(find.text('Chegou rápido')).dy),
    );
  });

  testWidgets('sem título ou com título em branco mostra só a mensagem', (tester) async {
    await pump(tester);
    final height = tester.getSize(find.byType(MBCommentProductCard)).height;

    await pump(tester, title: '  ');
    expect(tester.getSize(find.byType(MBCommentProductCard)).height, height);
    expect(find.text('Chegou rápido'), findsOneWidget);
  });

  testWidgets('só com título não reserva linha para a mensagem', (tester) async {
    await pump(tester, title: 'Lindo', text: '');

    expect(find.text('Lindo'), findsOneWidget);
    expect(find.text(''), findsNothing);
  });

  testWidgets('título longo corta no card resumido e aparece inteiro na lista', (tester) async {
    final title = 'Muito bonito ' * 6;
    await pump(tester, title: title);
    expect(tester.widget<Text>(find.text(title.trim())).maxLines, 1);

    await pump(tester, title: title, maxLines: null);
    expect(tester.widget<Text>(find.text(title.trim())).maxLines, isNull);
    expect(tester.takeException(), isNull);
  });
}
