import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/buttons/mb_text_btn.dart';
import 'package:my_boxy_ds/components/containers/mb_box_rounded_container.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import 'package:my_boxy_ds/ui/formatters/mb_brazilian_currency_formatter.dart';

class MBBalanceCardLine {
  const MBBalanceCardLine({required this.label, required this.value});

  final String label;
  final String value;
}

class MBBalanceCard extends StatelessWidget {
  const MBBalanceCard({
    super.key,
    required this.label,
    required this.amountCents,
    this.caption,
    this.lines = const [],
    this.actionLabel,
    this.onAction,
  });

  final String label;
  final int amountCents;
  final String? caption;
  final List<MBBalanceCardLine> lines;
  final String? actionLabel;
  final VoidCallback? onAction;

  String get _amount => MBBrazilianCurrencyFormatter.formatCents(BigInt.from(amountCents.abs()));

  @override
  Widget build(BuildContext context) {
    final negative = amountCents < 0;
    return MBBoxRoundedContainer(
      padding: const EdgeInsets.all(AppSizes.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.small,
        children: [
          Text(
            label,
            style: AppTextStyles.description.copyWith(color: AppColors.grey600, letterSpacing: -0.3),
          ),
          Semantics(
            label: '$label: ${negative ? '-' : ''}R\$ $_amount',
            excludeSemantics: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: AppSizes.sm,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSizes.sm),
                  child: Text(
                    '${negative ? '-' : ''}R\$',
                    style: AppTextStyles.price.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey900.withAlpha(180),
                    ),
                  ),
                ),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _amount,
                      maxLines: 1,
                      style: AppTextStyles.price.copyWith(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -1,
                        color: AppColors.grey900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (caption != null)
            Text(caption!, style: AppTextStyles.description.copyWith(color: AppColors.grey500)),
          if (lines.isNotEmpty) ...[
            const Divider(height: AppSizes.medium, color: AppColors.grey200),
            for (final line in lines)
              Row(
                spacing: AppSizes.small,
                children: [
                  Expanded(
                    child: Text(
                      line.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.description.copyWith(color: AppColors.grey600),
                    ),
                  ),
                  Text(
                    line.value,
                    style: AppTextStyles.bodyMediumStrong.copyWith(color: AppColors.grey900),
                  ),
                ],
              ),
          ],
          if (actionLabel != null && onAction != null)
            MBTextButton(
              title: actionLabel,
              size: MBTextButtonSize.small,
              textColor: AppColors.focus,
              horizontalAlign: MainAxisAlignment.start,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
