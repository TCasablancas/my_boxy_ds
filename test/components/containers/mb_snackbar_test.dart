import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/buttons/mb_pill_btn.dart';
import 'package:my_boxy_ds/components/containers/mb_snackbar.dart';

Widget _app(void Function(BuildContext context) onTap) => MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: TextButton(onPressed: () => onTap(context), child: const Text('abrir')),
          ),
        ),
      ),
    );

double _remaining(WidgetTester tester) =>
    tester.widget<FractionallySizedBox>(
      find.descendant(of: find.byType(MBSnackbar), matching: find.byType(FractionallySizedBox)),
    ).widthFactor!;

void main() {
  testWidgets('mostra título, descrição e o botão de fechar', (tester) async {
    await tester.pumpWidget(_app((context) => MBSnackbar.show(
          context,
          title: 'Aceite os termos',
          description: 'Para criar sua conta.',
          type: MBSnackbarType.warning,
        )));

    await tester.tap(find.text('abrir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 320));

    expect(find.text('Aceite os termos'), findsOneWidget);
    expect(find.text('Para criar sua conta.'), findsOneWidget);
    expect(find.byIcon(LucideIcons.x), findsOneWidget);
    expect(find.byIcon(LucideIcons.square_exclamation_point), findsOneWidget);
  });

  testWidgets('fecha sozinho depois de 6 s, com a linha de tempo diminuindo', (tester) async {
    await tester.pumpWidget(_app((context) => MBSnackbar.show(context, title: 'Aviso')));

    await tester.tap(find.text('abrir'));
    await tester.pump();
    expect(_remaining(tester), 1.0);

    await tester.pump(const Duration(seconds: 3));
    expect(_remaining(tester), closeTo(0.5, 0.01));

    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Aviso'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Aviso'), findsNothing);
  });

  testWidgets('o X fecha com a animação de saída', (tester) async {
    await tester.pumpWidget(_app((context) => MBSnackbar.show(context, title: 'Aviso')));

    await tester.tap(find.text('abrir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 320));
    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Aviso'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Aviso'), findsNothing);
  });

  testWidgets('com ações mostra os dois botões, sem o X, e a ação fecha', (tester) async {
    final tapped = <String>[];
    await tester.pumpWidget(_app((context) => MBSnackbar.show(
          context,
          title: 'Falha ao salvar',
          type: MBSnackbarType.error,
          secondaryAction: MBSnackbarAction(label: 'Cancelar', onPressed: () => tapped.add('cancelar')),
          primaryAction: MBSnackbarAction(label: 'Tentar de novo', onPressed: () => tapped.add('tentar')),
        )));

    await tester.tap(find.text('abrir'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 320));

    expect(find.byType(MBPillBtn), findsNWidgets(2));
    expect(find.byIcon(LucideIcons.x), findsNothing);

    await tester.tap(find.text('Tentar de novo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(tapped, ['tentar']);
    expect(find.text('Falha ao salvar'), findsNothing);
  });

  testWidgets('um snackbar novo substitui o anterior', (tester) async {
    var count = 0;
    await tester.pumpWidget(_app((context) => MBSnackbar.show(context, title: 'Aviso ${++count}')));

    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 320));
    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 320));

    expect(find.text('Aviso 1'), findsNothing);
    expect(find.text('Aviso 2'), findsOneWidget);
    expect(find.byType(MBSnackbar), findsOneWidget);

    await tester.pumpAndSettle();
  });

  testWidgets('dismiss pelo handle fecha', (tester) async {
    late MBSnackbarHandle handle;
    await tester.pumpWidget(_app((context) => handle = MBSnackbar.show(context, title: 'Aviso')));

    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 320));
    expect(handle.isActive, isTrue);

    handle.dismiss();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(handle.isActive, isFalse);
    expect(find.text('Aviso'), findsNothing);
  });
}
