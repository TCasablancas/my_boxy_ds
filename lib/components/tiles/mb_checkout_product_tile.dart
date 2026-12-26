import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/labels/mb_checkout_tile_price.dart';
import 'package:my_boxy_ds/components/mb_separator.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import '../labels/mb_cutted_price_label.dart';

/// Linha de produto no resumo do checkout: foto, nome, detalhe e preço.
///
/// [price] é o valor da linha (unitário x quantidade). [originalPrice] só
/// aparece riscado quando é maior que [price]. [quantity] acima de 1 mostra
/// o selo `xN` na foto.
class MBCheckoutProductTile extends StatelessWidget {
  const MBCheckoutProductTile({
    super.key,
    required this.title,
    required this.price,
    this.subtitle,
    this.imageUrl,
    this.originalPrice,
    this.quantity = 1,
    this.isLast,
  });

  final String title;
  final double price;
  final String? subtitle;
  final String? imageUrl;
  final double? originalPrice;
  final int quantity;
  final bool? isLast;

  static const double _imageSize = 40;

  @override
  Widget build(BuildContext context) {
    final cutted = originalPrice;
    final detail = subtitle;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AppSizes.xs),
          child: Row(
            spacing: AppSizes.medium,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _image(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyMediumStrong.copyWith(
                        color: AppColors.textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (detail != null && detail.isNotEmpty)
                      Text(
                        detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.description,
                      ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (cutted != null && cutted > price) MBCuttedPriceLabel(price: cutted),
                  MBCheckoutTilePrice(price: price),
                ],
              ),
            ],
          ),
        ),
        if (isLast != true)
          MBSeparator(),
      ],
    );
  }

  Widget _image() {
    final placeholder = Container(
      width: _imageSize,
      height: _imageSize,
      decoration: BoxDecoration(
        color: AppColors.grey200,
        borderRadius: AppRadius.allMedium,
      ),
    );
    final url = imageUrl;
    final image = url == null || url.isEmpty
        ? placeholder
        : ClipRRect(
            borderRadius: AppRadius.allMedium,
            child: Image.network(
              url,
              width: _imageSize,
              height: _imageSize,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => placeholder,
            ),
          );
    if (quantity <= 1) return image;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        image,
        Positioned(
          top: -AppSizes.xs,
          right: -AppSizes.xs,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.allMedium,
            ),
            child: Text(
              'x$quantity',
              style: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryDark),
            ),
          ),
        ),
      ],
    );
  }
}
