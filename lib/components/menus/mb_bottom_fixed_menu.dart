import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBBottomFixedMenu extends StatelessWidget {
  final IconData? extraActionIcon;
  final VoidCallback? onExtraActionTap;
  final VoidCallback? onCartTap;
  final VoidCallback? onMenuTap;

  /// Itens no carrinho, mostrados no badge do botão. Nulo ou 0 esconde o badge.
  final int? cartItemsCount;

  const MBBottomFixedMenu({
    super.key,
    this.extraActionIcon,
    this.cartItemsCount,
    required this.onExtraActionTap,
    required this.onCartTap,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 3.0, sigmaY: 3.0,
        ),
        child: Container(
          width: 240.0,
          height: 80,
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSizes.small,
            children: [
              MBRoundedIconButton(
                icon: extraActionIcon ?? LucideIcons.circle_off,
                iconColor: AppColors.primary,
                backgroundColor: AppColors.primaryLight,
                width: 44, height: 44,
                onPressed: () => onExtraActionTap?.call(),
              ),
              MBRoundedIconButton(
                icon: LucideIcons.package_check,
                iconColor: AppColors.primary,
                backgroundColor: Colors.white,
                width: 44, height: 44,
                onPressed: () => onExtraActionTap?.call(),
              ),
              MBFloatingCartButton(
                items: cartItemsCount,
                onPressed: () => onCartTap?.call(),
              ),
              MBRoundedIconButton(
                icon: LucideIcons.message_square_dot,
                iconColor: AppColors.primary,
                backgroundColor: Colors.white,
                width: 44, height: 44,
                onPressed: () => onExtraActionTap?.call(),
              ),
              MBRoundedIconButton(
                icon: LucideIcons.text_align_justify,
                iconColor: AppColors.primary,
                width: 44, height: 44,
                backgroundColor: Colors.white,
                onPressed: () => onMenuTap?.call(),
              ),
            ],
          ), 
        ),
      ),
    );
  }
}