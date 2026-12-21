import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

import '../mb_separator.dart';

class MBLightItemTile extends StatelessWidget {
  const MBLightItemTile({
    super.key,
    this.label,
    this.description,
    this.actionIcon,
    this.iconColor,
    this.icon,
    this.iconSize,
    this.padding,
    this.onTap,
    this.onActionTap,
    this.actionLabel,
    this.descriptionMaxLines,
    this.trailing,
    this.hasSeparator,
  });

  final String? label;
  final String? description;
  final Color? iconColor;
  final IconData? icon;
  final IconData? actionIcon;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;
  final String? actionLabel;
  final int? descriptionMaxLines;
  final Widget? trailing;
  final bool? hasSeparator;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding:
                  padding ?? EdgeInsets.symmetric(horizontal: AppSizes.medium),
              child: Row(
                spacing: AppSizes.medium,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: iconSize ?? 24,
                    color: iconColor ?? AppColors.neutral900,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (label != null)
                          Text(
                            label ?? '',
                            style: AppTextStyles.snackbar(AppColors.grey400)
                                .copyWith(letterSpacing: -0.5),
                          ),
                        if (description != null)
                          Text(
                            description ?? '',
                            style: AppTextStyles.bodyLarge.copyWith(
                              letterSpacing: -0.5,
                              fontWeight: FontWeight.w300,
                            ),
                            maxLines: descriptionMaxLines,
                            overflow: descriptionMaxLines == null
                                ? null
                                : TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  ?trailing,
                  if (onActionTap == null)
                    Icon(actionIcon, size: 14, color: AppColors.grey600)
                  else
                    _actionButton(),
                ],
              ),
            ),
          ),
        ),
        if (hasSeparator == true)
          MBSeparator(),
      ],
    );
  }

  Widget _actionButton() {
    return Semantics(
      button: true,
      label: actionLabel,
      child: GestureDetector(
        onTap: onActionTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox.square(
          dimension: 44,
          child: Icon(
            actionIcon,
            size: AppSizes.medium,
            color: AppColors.grey600,
          ),
        ),
      ),
    );
  }
}
