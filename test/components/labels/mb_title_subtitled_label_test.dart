import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/labels/mb_title_subtitled_label.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

Color? _colorOf(WidgetTester tester, String text) => tester.widget<Text>(find.text(text)).style?.color;

void main() {
  testWidgets('subtítulo usa grey500 por padrão', (tester) async {
    await tester.pumpWidget(_wrap(const MBTitleSubtitled(title: 'Título', description: 'Subtítulo')));

    expect(_colorOf(tester, 'Subtítulo'), AppColors.grey500);
  });

  testWidgets('descriptionColor muda só a cor do subtítulo', (tester) async {
    await tester.pumpWidget(_wrap(const MBTitleSubtitled(
      title: 'Título',
      description: 'Subtítulo',
      color: AppColors.white,
      descriptionColor: AppColors.primary,
      type: MBTitleSubtitledLabelType.small,
    )));

    expect(_colorOf(tester, 'Subtítulo'), AppColors.primary);
    expect(_colorOf(tester, 'Título'), AppColors.white);
  });
}
