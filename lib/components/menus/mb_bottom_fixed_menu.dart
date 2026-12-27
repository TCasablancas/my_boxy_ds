import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBBottomFixedMenu extends StatelessWidget {
  const MBBottomFixedMenu({
    super.key,
    this.onOrdersTap,
    this.onChatTap,
    this.onMenuTap,
    this.onStoreTap,
    this.onCartTap,
    this.cartItemsCount,
    this.notificationsCount = 0,
    this.ordersLabel = 'Minhas compras',
    this.chatLabel = 'Notificações',
    this.menuLabel = 'Menu',
    this.storeLabel = 'Loja',
  });

  final VoidCallback? onOrdersTap;
  final VoidCallback? onChatTap;
  final VoidCallback? onMenuTap;
  final VoidCallback? onStoreTap;
  final VoidCallback? onCartTap;
  final int? cartItemsCount;
  final int notificationsCount;
  final String ordersLabel;
  final String chatLabel;
  final String menuLabel;
  final String storeLabel;

  @override
  Widget build(BuildContext context) {
    return MBBottomMenuBar(
      leading: [
        MBBottomMenuIconButton(icon: LucideIcons.package_check, label: ordersLabel, onTap: onOrdersTap),
        MBBottomMenuIconButton(
          icon: LucideIcons.message_square_dot,
          label: chatLabel,
          onTap: onChatTap,
          badgeCount: notificationsCount,
        ),
        MBBottomMenuIconButton(icon: LucideIcons.text_align_justify, label: menuLabel, onTap: onMenuTap),
      ],
      trailing: [
        MBBottomMenuIconButton(
          icon: LucideIcons.store,
          label: storeLabel,
          onTap: onStoreTap,
          backgroundColor: AppColors.primaryLight,
        ),
        MBFloatingCartButton(
          items: cartItemsCount,
          onPressed: () => onCartTap?.call(),
        ),
      ],
    );
  }
}
