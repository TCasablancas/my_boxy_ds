import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/components/labels/mb_price_value_label.dart';
import '../../ui/design_tokens/design_tokens.dart';
import '../../ui/formatters/mb_brazilian_currency_formatter.dart';
import '../buttons/mb_rounded_icon_btn.dart';
import '../counter/mb_main_counter.dart';

class MBCartCard extends StatelessWidget {
  const MBCartCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.count,
    required this.onCountChanged,
    required this.isSelected,
    required this.onTap,
    required this.onTapOptions,
    this.subtitle,
    this.description,
    this.badge,
    this.onRemove,
    this.optionsIcon = LucideIcons.ellipsis,
  }) : assert(count >= 0);

  final String imageUrl;
  final String title;
  final String? subtitle;
  final String? description;
  final String? badge;
  final double price;
  final int count;
  final ValueChanged<int> onCountChanged;
  final VoidCallback? onRemove;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onTapOptions;
  final IconData optionsIcon;

  static const double compactWidth = 260;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          // padding: const EdgeInsets.all(AppSizes.xs),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.allXLarge,
            boxShadow: AppShadows.card,
            border: Border.fromBorderSide(
              isSelected ? AppBorders.xThickLight : const BorderSide(color: AppColors.transparent, width: 3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _CartCardImage(
                imageUrl: imageUrl,
                badge: badge,
                price: price,
                optionsIcon: optionsIcon,
                onTapOptions: onTapOptions,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.small, AppSizes.small, AppSizes.small, 0
                ),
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
                    if (subtitle != null && subtitle!.isNotEmpty)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.grey500,
                          letterSpacing: -0.5,
                        ),
                      ),
                    if (description != null && description!.isNotEmpty)
                      Text(
                        description!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.grey500,
                          letterSpacing: -0.5,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.small),
              LayoutBuilder(
                builder: (context, constraints) {
                  // final pricePill = _PricePill(label: _formatPrice(price));
                  // final counter = _CartCardCounter(count: count, onChanged: onCountChanged, onRemove: onRemove);
                  // if (constraints.maxWidth < compactWidth) {
                    return Column(
                      // crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSizes.small,
                      children: [
                        // Padding(
                        //   padding: EdgeInsets.only(left: AppSizes.small),
                        //   child: Align(
                        //       alignment: Alignment.centerLeft,
                        //       child: pricePill
                        //   ),
                        // ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.small,
                            vertical: AppSizes.small,
                          ),
                          child: MBMainCounter(
                            count: count,
                            onChanged: onCountChanged,
                            onRemove: onRemove,
                            alignment: MainAxisAlignment.spaceBetween,
                          ),
                        )
                      ],
                    );
                  // }
                  // return Row(
                  //   children: [
                  //     Flexible(child: pricePill),
                  //     const SizedBox(width: AppSizes.small),
                  //     Flexible(child: counter),
                  //   ],
                  // );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartCardImage extends StatelessWidget {
  const _CartCardImage({
    required this.imageUrl,
    required this.badge,
    required this.price,
    required this.optionsIcon,
    required this.onTapOptions,
  });

  final String imageUrl;
  final String? badge;
  final double price;
  final IconData optionsIcon;
  final VoidCallback onTapOptions;

  static String _formatPrice(double value) => 'R\$ ${
      MBBrazilianCurrencyFormatter.formatCents(
          BigInt.from((value * 100).round())
      )
  }';

  @override
  Widget build(BuildContext context) {
    const placeholder = ColoredBox(
      color: AppColors.grey100,
      child: Center(child: Icon(LucideIcons.image, color: AppColors.grey500)),
    );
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
            if (badge != null && badge!.isNotEmpty)
              Positioned(
                top: AppSizes.small, left: AppSizes.small, right: AppSizes.xxl,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.small, vertical: AppSizes.xs),
                    decoration: BoxDecoration(
                      color: AppColors.black.withValues(alpha: 0.45),
                      borderRadius: AppRadius.allFull,
                    ),
                    child: Text(
                      badge!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelSmall.copyWith(color: AppColors.textOnDark),
                    ),
                  ),
                ),
              ),
            Positioned(
              top: AppSizes.small,
              right: AppSizes.small,
              child: MBRoundedIconButton(
                icon: optionsIcon,
                iconColor: AppColors.grey900,
                backgroundColor: AppColors.white,
                width: 24,
                height: 24,
                onPressed: onTapOptions,
              ),
            ),
            Positioned(
              bottom: AppSizes.small,
              left: AppSizes.small,
              child: _PricePill(label: _formatPrice(price))
            )
          ],
        ),
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({required this.label});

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