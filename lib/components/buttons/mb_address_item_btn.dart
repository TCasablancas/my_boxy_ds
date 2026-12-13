import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/components/buttons/mb_square_icon_btn.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBAddressItemButton extends StatelessWidget {
  const MBAddressItemButton({
    super.key,
    required this.title,
    this.address,
    required this.isSelected,
    this.iconName = 'house',
    this.icon,
    this.onTap,
    this.onTapEdit,
    this.onTapDelete,
    this.backgroundColor,
  });

  final String title;
  final String? address;
  final bool isSelected;
  final String iconName;
  final IconData? icon;
  final VoidCallback? onTap;
  final VoidCallback? onTapEdit;
  final VoidCallback? onTapDelete;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(
          AppSizes.medium, AppSizes.md, AppSizes.md, AppSizes.md
        ),
        decoration: BoxDecoration(
          color: isSelected
            ? backgroundColor?.withAlpha(40) ?? AppColors.primaryLight.withAlpha(40)
            : AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.medium),
          border: Border.all(
            color: isSelected
              ? backgroundColor?.withAlpha(40) ?? AppColors.primary.withAlpha(40)
              : AppColors.white,
            width: 3,
          ),
        ),
        child: Row(
          spacing: AppSizes.small,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSizes.small,
                children: [
                  Row(
                    spacing: AppSizes.small,
                    children: [
                      Icon(
                        icon ?? MBAddressLucideIcons.fromName(iconName),
                        color: backgroundColor?.withAlpha(120) ?? AppColors.primary,
                        size: 16,
                      ),
                      Text(
                        title,
                        style: AppTextStyles.bodyLarge.copyWith(
                          letterSpacing: -0.5,
                          color: backgroundColor ?? AppColors.primaryDark,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    ],
                  ),
                  if (address != null)
                    Text(
                      address ?? '',
                      style: AppTextStyles.appBarTitle.copyWith(letterSpacing: -0.5),
                    ),
                ],
              )
            ),
            Column(
              spacing: AppSizes.small,
              children: [
                if (onTapEdit != null)
                  MBSquareIconBtn(
                    icon: LucideIcons.pen_line,
                    iconColor: backgroundColor ?? AppColors.primary,
                    iconSize: 12,
                    padding: 12,
                    radius: BorderRadius.circular(14.0),
                    backgroundColor: isSelected
                      ? backgroundColor?.withAlpha(40) ?? AppColors.primaryLight.withAlpha(120)
                      : AppColors.grey100,
                    onTap: onTapEdit,
                  ),
                if (onTapDelete != null)
                  MBSquareIconBtn(
                    icon: LucideIcons.trash,
                    iconColor: AppColors.error,
                    iconSize: 12,
                    padding: 12,
                    radius: BorderRadius.circular(14.0),
                    backgroundColor: AppColors.white,
                    onTap: onTapDelete,
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

abstract final class MBAddressLucideIcons {
  static IconData fromName(String name) {
    return switch (name
        .trim()
        .toLowerCase()
        .replaceAll('-', '_')
        .replaceFirst('lucideicons.', '')) {
      'house' => LucideIcons.house,
      'building_2' => LucideIcons.building,
      'briefcase_business' => LucideIcons.briefcase_business,
      'landmark' => LucideIcons.landmark,
      'map_pin' => LucideIcons.map_pin,
      'map_pinned' => LucideIcons.map_pinned,
      _ => throw ArgumentError.value(
        name,
        'name',
        'Unsupported address Lucide icon.',
      ),
    };
  }
}
