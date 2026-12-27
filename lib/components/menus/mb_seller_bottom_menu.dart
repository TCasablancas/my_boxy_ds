import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBSellerBottomMenu extends StatelessWidget {
  const MBSellerBottomMenu({
    super.key,
    required this.onSalesTap,
    this.onWalletTap,
    required this.onAddProductTap,
    required this.onMessagesTap,
    required this.onMenuTap,
    this.salesLabel = 'Minhas vendas',
    this.walletLabel = 'Minha carteira',
    this.addProductLabel = 'Novo produto',
    this.messagesLabel = 'Notificações',
    this.menuLabel = 'Menu',
    this.notificationsCount = 0,
  });

  final VoidCallback onSalesTap;
  final VoidCallback? onWalletTap;
  final VoidCallback onAddProductTap;
  final VoidCallback onMessagesTap;
  final VoidCallback onMenuTap;
  final String salesLabel;
  final String walletLabel;
  final String addProductLabel;
  final String messagesLabel;
  final String menuLabel;
  final int notificationsCount;

  @override
  Widget build(BuildContext context) {
    return MBBottomMenuBar(
      leading: [
        MBBottomMenuIconButton(icon: LucideIcons.receipt_text, label: salesLabel, onTap: onSalesTap),
        MBBottomMenuIconButton(
          icon: LucideIcons.message_square_dot,
          label: messagesLabel,
          onTap: onMessagesTap,
          badgeCount: notificationsCount,
        ),
        MBBottomMenuIconButton(icon: LucideIcons.text_align_justify, label: menuLabel, onTap: onMenuTap),
      ],
      trailing: [
        if (onWalletTap != null)
          MBBottomMenuIconButton(
            icon: LucideIcons.wallet,
            label: walletLabel,
            onTap: onWalletTap,
            backgroundColor: AppColors.primaryLight,
          ),
        MBBottomMenuIconButton(
          icon: LucideIcons.plus,
          label: addProductLabel,
          onTap: onAddProductTap,
          iconColor: AppColors.white,
          backgroundColor: AppColors.primary,
          size: 52,
        ),
      ],
    );
  }
}
