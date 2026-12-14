import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import 'package:my_boxy_ds/components/labels/mb_title_subtitled_label.dart';

import 'mb_main_selector.dart';

class MBSquareCheckSelector extends StatelessWidget {
  const MBSquareCheckSelector({
    super.key,
    required this.label,
    this.description,
    required this.isSelected,
    this.onTap,
    this.onSelectionChanged,
    this.background,
    this.border,
  });

  final String label;
  final String? description;
  final bool isSelected;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onSelectionChanged;
  final Color? background;
  final Border? border;

  void _toggleSelection() {
    onSelectionChanged?.call(!isSelected);
    onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.transparent,
      borderRadius: BorderRadius.circular(AppSizes.medium),
      child: InkWell(
        onTap: onSelectionChanged == null && onTap == null
          ? null : _toggleSelection,
        borderRadius: BorderRadius.circular(AppSizes.medium),
        child: Container(
          padding: EdgeInsets.all(AppSizes.md),
          decoration: BoxDecoration(
            color: background ?? AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.medium),
            border: border,
          ),
          child: Row(
            spacing: AppSizes.sm,
            children: [
              Padding(
                padding: EdgeInsets.all(AppSizes.small),
                child: MBMainSelector(
                  value: isSelected ? 'on' : 'off',
                ),
              ),
              Expanded(
                child: MBTitleSubtitled(
                  title: label,
                  description: description ?? '',
                  type: .small,
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
