import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import 'package:my_boxy_ds/ui/formatters/mb_brazilian_currency_formatter.dart';

enum MBTransactionTone { credit, debit, neutral, failed }

class MBTransactionTile extends StatelessWidget {
  const MBTransactionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.amountCents,
    this.subtitle,
    this.statusLabel,
    this.tone = MBTransactionTone.neutral,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? statusLabel;
  final int amountCents;
  final MBTransactionTone tone;
  final VoidCallback? onTap;

  static ({Color background, Color foreground}) colorsFor(MBTransactionTone tone) => switch (tone) {
    MBTransactionTone.credit => (background: AppColors.success.withValues(alpha: 0.15), foreground: AppColors.success),
    MBTransactionTone.debit => (background: AppColors.grey100, foreground: AppColors.grey900),
    MBTransactionTone.neutral => (background: AppColors.focusLight, foreground: AppColors.focus),
    MBTransactionTone.failed => (background: AppColors.errorLight, foreground: AppColors.errorStrong),
  };

  String get amountLabel {
    final sign = amountCents > 0 ? '+' : amountCents < 0 ? '-' : '';
    final value = MBBrazilianCurrencyFormatter.formatCents(BigInt.from(amountCents.abs()));
    return '$sign R\$ $value'.trim();
  }

  @override
  Widget build(BuildContext context) {
    final colors = colorsFor(tone);
    final hasSubtitle = subtitle != null && subtitle!.isNotEmpty;
    final hasStatus = statusLabel != null && statusLabel!.isNotEmpty;
    return Semantics(
      button: onTap != null,
      label: [title, if (hasSubtitle) subtitle!, if (hasStatus) statusLabel!, amountLabel].join(', '),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.small),
          child: Row(
            spacing: AppSizes.md,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: colors.background, shape: BoxShape.circle),
                child: Icon(icon, size: 18, color: colors.foreground),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.xs,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMediumStrong.copyWith(color: AppColors.grey900),
                    ),
                    if (hasSubtitle)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.description.copyWith(color: AppColors.grey500),
                      ),
                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: AppSizes.xs,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        amountLabel,
                        maxLines: 1,
                        style: AppTextStyles.bodyMediumStrong.copyWith(
                          color: tone == MBTransactionTone.debit ? AppColors.grey900 : colors.foreground,
                          decoration: tone == MBTransactionTone.failed ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    if (hasStatus)
                      Text(
                        statusLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: AppTextStyles.labelSmall.copyWith(color: colors.foreground),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
