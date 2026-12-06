import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/components/labels/mb_price_pill.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import 'package:my_boxy_ds/ui/formatters/mb_brazilian_currency_formatter.dart';

enum MBOrderStatusTone { progress, success, danger, neutral }

class MBOrderCard extends StatelessWidget {
  const MBOrderCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.code,
    required this.statusLabel,
    this.statusTone = MBOrderStatusTone.progress,
    this.subtitle,
    this.price,
    this.onTap,
  });

  final String imageUrl;
  final String title;
  final String? subtitle;
  final String code;
  final String statusLabel;
  final MBOrderStatusTone statusTone;
  final double? price;
  final VoidCallback? onTap;

  static ({Color background, Color foreground}) colorsFor(MBOrderStatusTone tone) => switch (tone) {
    MBOrderStatusTone.progress => (background: AppColors.focusLight, foreground: AppColors.focus),
    MBOrderStatusTone.success => (background: AppColors.success.withValues(alpha: 0.15), foreground: AppColors.success),
    MBOrderStatusTone.danger => (background: AppColors.errorLight, foreground: AppColors.errorStrong),
    MBOrderStatusTone.neutral => (background: AppColors.grey100, foreground: AppColors.grey700),
  };

  @override
  Widget build(BuildContext context) {
    final hasSubtitle = subtitle != null && subtitle!.isNotEmpty;
    return Semantics(
      button: true,
      label: [statusLabel, title, if (hasSubtitle) subtitle!, code].join(', '),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.allXLarge,
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _OrderCardImage(
                imageUrl: imageUrl,
                statusLabel: statusLabel,
                statusTone: statusTone,
                price: price,
              ),
              Padding(
                padding: const EdgeInsets.all(AppSizes.small),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.xs,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.description.copyWith(
                        color: AppColors.grey900,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                    ),
                    if (hasSubtitle)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.grey500,
                          letterSpacing: -0.5,
                        ),
                      ),
                    Row(
                      spacing: AppSizes.xs,
                      children: [
                        const Icon(LucideIcons.receipt_text, size: 12, color: AppColors.grey700),
                        Expanded(
                          child: Text(
                            code,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.grey700,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ],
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

class _OrderCardImage extends StatelessWidget {
  const _OrderCardImage({
    required this.imageUrl,
    required this.statusLabel,
    required this.statusTone,
    required this.price,
  });

  final String imageUrl;
  final String statusLabel;
  final MBOrderStatusTone statusTone;
  final double? price;

  static String _formatPrice(double value) =>
      'R\$ ${MBBrazilianCurrencyFormatter.formatCents(BigInt.from((value * 100).round()))}';

  @override
  Widget build(BuildContext context) {
    const placeholder = ColoredBox(
      color: AppColors.grey100,
      child: Center(child: Icon(LucideIcons.image, color: AppColors.grey500)),
    );
    final colors = MBOrderCard.colorsFor(statusTone);
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: AppRadius.allLarge,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageUrl.isEmpty)
              placeholder
            else
              Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
            Positioned(
              top: AppSizes.small,
              left: AppSizes.small,
              right: AppSizes.small,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  key: const ValueKey('mb-order-card-status'),
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.small, vertical: AppSizes.xs),
                  decoration: BoxDecoration(
                    color: colors.background,
                    borderRadius: AppRadius.allFull,
                  ),
                  child: Text(
                    statusLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: colors.foreground,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ),
            ),
            if (price != null)
              Positioned(
                bottom: AppSizes.small,
                left: AppSizes.small,
                child: MBPricePill(label: _formatPrice(price!)),
              ),
          ],
        ),
      ),
    );
  }
}
