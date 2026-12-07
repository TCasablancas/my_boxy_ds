import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/buttons/mb_text_btn.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBEmptyStateView extends StatelessWidget {
  const MBEmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.large, vertical: AppSizes.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.small,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(color: AppColors.grey100, shape: BoxShape.circle),
            child: Icon(icon, size: 24, color: AppColors.grey600),
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumStrong.copyWith(color: AppColors.grey900),
          ),
          if (description != null)
            Text(
              description!,
              textAlign: TextAlign.center,
              style: AppTextStyles.description.copyWith(color: AppColors.grey500),
            ),
          if (actionLabel != null && onAction != null)
            MBTextButton(
              title: actionLabel,
              size: MBTextButtonSize.small,
              textColor: AppColors.focus,
              horizontalAlign: MainAxisAlignment.center,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
