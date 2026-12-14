import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import '../labels/mb_title_subtitled_label.dart';

class MBInlineInfoCard extends StatelessWidget {
  final String title;
  final String? description;
  final IconData? icon;
  final IconData? actionIcon;
  final String? actionLabel;
  final Color? backgroundColor;
  final EdgeInsets? margin;
  final VoidCallback? onAction;

  const MBInlineInfoCard({
    super.key,
    required this.title,
    this.description,
    this.icon,
    this.actionIcon,
    this.actionLabel,
    this.backgroundColor,
    this.margin,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onAction,
      child: Container(
        margin: margin ?? EdgeInsets.all(0),
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.medium,
          vertical: AppSizes.md
        ),
        decoration: BoxDecoration(
          color: backgroundColor?.withAlpha(40) ?? AppColors.primaryLight.withAlpha(80),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          spacing: AppSizes.md,
          children: [
            if (icon != null)
              Icon(
                icon,
                size: AppSizes.medium,
                color: backgroundColor ?? AppColors.grey400
              ),
            Expanded(
              child: MBTitleSubtitled(
                title: title,
                color: backgroundColor ?? AppColors.grey700,
                description: description ?? '',
                descriptionColor: backgroundColor ?? AppColors.grey400,
                type: .small,
              )
            ),
            if (actionIcon != null && onAction != null)
              SizedBox(
                width: AppSizes.medium,
                child: Icon(
                  actionIcon ?? LucideIcons.chevron_right,
                  size: AppSizes.medium,
                  color: backgroundColor ?? AppColors.primary
                )
              )
          ],
        )
      ),
    );
  }
}
