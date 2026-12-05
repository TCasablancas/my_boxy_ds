import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBSellerBottomMenu extends StatelessWidget {
  const MBSellerBottomMenu({
    super.key,
    required this.onSalesTap,
    required this.onWalletTap,
    required this.onAddProductTap,
    required this.onMessagesTap,
    required this.onMenuTap,
    this.salesLabel = 'Minhas vendas',
    this.walletLabel = 'Carteira',
    this.addProductLabel = 'Adicionar produto',
    this.messagesLabel = 'Mensagens',
    this.menuLabel = 'Menu',
  });

  final VoidCallback onSalesTap;
  final VoidCallback onWalletTap;
  final VoidCallback onAddProductTap;
  final VoidCallback onMessagesTap;
  final VoidCallback onMenuTap;
  final String salesLabel;
  final String walletLabel;
  final String addProductLabel;
  final String messagesLabel;
  final String menuLabel;

  static const double _buttonSize = 44;
  static const double _addButtonSize = 52;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
        child: Container(
          height: 80,
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSizes.small,
            children: [
              _button(LucideIcons.receipt_text, salesLabel, onSalesTap),
              _button(LucideIcons.wallet, walletLabel, onWalletTap),
              Semantics(
                button: true,
                label: addProductLabel,
                excludeSemantics: true,
                child: MBRoundedIconButton(
                  icon: LucideIcons.plus,
                  iconColor: AppColors.white,
                  backgroundColor: AppColors.primary,
                  width: _addButtonSize,
                  height: _addButtonSize,
                  onPressed: onAddProductTap,
                ),
              ),
              _button(LucideIcons.message_square_dot, messagesLabel, onMessagesTap),
              _button(LucideIcons.text_align_justify, menuLabel, onMenuTap),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(IconData icon, String label, VoidCallback onTap) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: MBRoundedIconButton(
        icon: icon,
        iconColor: AppColors.primary,
        backgroundColor: AppColors.white,
        width: _buttonSize,
        height: _buttonSize,
        onPressed: onTap,
      ),
    );
  }
}
