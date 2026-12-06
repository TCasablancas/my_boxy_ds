import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/labels/mb_price_value_label.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBPricePill extends StatelessWidget {
  const MBPricePill({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.small),
      decoration: const BoxDecoration(color: AppColors.grey100, borderRadius: AppRadius.allFull),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: MBPriceValueLabel(price: label)
      ),
    );
  }
}
