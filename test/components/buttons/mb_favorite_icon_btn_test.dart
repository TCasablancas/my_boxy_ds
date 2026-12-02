import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/buttons/mb_button_tokens.dart';
import 'package:my_boxy_ds/components/buttons/mb_favorite_icon_btn.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));

double _scale(WidgetTester tester) =>
    tester.widget<ScaleTransition>(
      find.descendant(of: find.byType(MBFavoriteIconButton), matching: find.byType(ScaleTransition)).first,
    ).scale.value;

void main() {
  testWidgets('favoritado mostra o coração cheio em vermelho', (tester) async {
    await tester.pumpWidget(_app(const MBFavoriteIconButton(isActive: true)));

    final icon = tester.widget<Icon>(find.byIcon(Icons.favorite_rounded));
    expect(icon.color, MBButtonColors.mainRed);
    expect(find.byIcon(LucideIcons.heart_plus), findsNothing);
  });

  testWidgets('sem favorito mostra o contorno', (tester) async {
    await tester.pumpWidget(_app(const MBFavoriteIconButton()));

    expect(find.byIcon(LucideIcons.heart_plus), findsOneWidget);
    expect(find.byIcon(Icons.favorite_rounded), findsNothing);
  });

  testWidgets('toque troca o ícone com os dois visíveis durante a transição', (tester) async {
    final changes = <bool>[];
    await tester.pumpWidget(_app(MBFavoriteIconButton(onPressed: changes.add)));

    await tester.tap(find.byType(MBFavoriteIconButton));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    expect(find.byIcon(LucideIcons.heart_plus), findsOneWidget);
    expect(find.byType(ClipRect), findsWidgets);

    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    expect(find.byIcon(LucideIcons.heart_plus), findsNothing);
    expect(changes, [true]);
  });

  testWidgets('toque faz o bump e volta ao tamanho normal', (tester) async {
    await tester.pumpWidget(_app(const MBFavoriteIconButton()));
    expect(_scale(tester), 1.0);

    await tester.tap(find.byType(MBFavoriteIconButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 128));
    expect(_scale(tester), greaterThan(1.2));

    await tester.pumpAndSettle();
    expect(_scale(tester), 1.0);
  });
}
