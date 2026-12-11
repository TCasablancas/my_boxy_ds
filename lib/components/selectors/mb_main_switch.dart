import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/components/labels/mb_title_subtitled_label.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

import 'mb_toggle_switch.dart';

class MBMainSwitch extends StatelessWidget {
  const MBMainSwitch({
    super.key,
    required this.title,
    required this.value,
    this.description = '',
    this.onChanged,
    this.activeColor = AppColors.primary,
    this.inactiveColor = AppColors.grey400,
    this.activeIcon = LucideIcons.check,
    this.inactiveIcon = LucideIcons.x,
    this.titleType = MBTitleSubtitledLabelType.defaultType,
    this.padding,
  });

  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final MBTitleSubtitledLabelType titleType;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Row(
        spacing: AppSizes.md,
        children: [
          Expanded(
            child: MBTitleSubtitled(
              title: title,
              description: description,
              type: titleType,
            ),
          ),
          MBToggleSwitch(
            value: value,
            onChanged: onChanged,
            activeColor: activeColor,
            inactiveColor: inactiveColor,
            activeIcon: activeIcon,
            inactiveIcon: inactiveIcon,
          ),
        ],
      ),
    );
  }
}
