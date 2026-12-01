import 'package:flutter/material.dart';
import 'mb_button_tokens.dart';

class MBFloatingCartButton extends StatelessWidget {
  final int? items;
  final VoidCallback? onPressed;

  const MBFloatingCartButton({super.key, this.items, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MBButtonColors.primaryLight,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(100),
        child: Container(
          height: 46,
          // width: items != null && items! > 0 ? 120 : 46,
          padding: EdgeInsets.symmetric(
            horizontal: items != null && items! > 0 ? 12 : 14,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: MBButtonColors.primaryLight
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              const Icon(
                Icons.shopping_cart_outlined,
                size: 16,
                color: MBButtonColors.primaryDark,
              ),
              // const SizedBox(width: 12),
              // Text(
              //   'Carrinho',
              //   style: mbButtonTextStyle(
              //     fontSize: 14,
              //     color: MBButtonColors.primaryDark,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              if (items != null && items! > 0) ...[
                // const SizedBox(width: 12),
                Container(
                  width: 24, height: 24,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: MBButtonColors.mainRed,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$items',
                    style: mbButtonTextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
