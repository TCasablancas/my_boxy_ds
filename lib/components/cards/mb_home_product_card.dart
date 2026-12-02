import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/labels/mb_price_value_label.dart';
import 'package:my_boxy_ds/components/containers/mb_box_rounded_container.dart';
import 'package:my_boxy_ds/components/containers/mb_product_card_image_container.dart';
import 'package:my_boxy_ds/components/labels/mb_title_subtitled_label.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

import '../buttons/mb_favorite_btn.dart';

class MBHomeProductCard extends StatelessWidget {

  const MBHomeProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  final MBProduct product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MBBoxRoundedContainer(
        hasShadow: true,
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.md, AppSizes.small, AppSizes.md, AppSizes.sm,
                ),
                child: MBTitleSubtitled(
                  title: product.title,
                  description: product.storeName,
                  type: .small,
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(AppSizes.sm),
                child: _imgCardContainer(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const double _imageHeight = 180;
  static const double _priceBandHeight = 84;

  Widget _imgCardContainer() {
    return SizedBox(
      height: _imageHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            MBProductCardImageContainer(url: product.imageUrl),
            IgnorePointer(
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.transparent, AppColors.transparent, AppColors.black],
                  stops: [0, 0.45, 0.85],
                ).createShader(rect),
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: ShaderMask(
                    blendMode: BlendMode.colorBurn,
                    shaderCallback: (rect) => const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.transparent, AppColors.transparent, AppColors.grey900],
                      stops: [0, 0.55, 0.95],
                    ).createShader(rect),
                    child: MBProductCardImageContainer(url: product.imageUrl),
                  )
                ),
              ),
            ),
            Positioned(
              left: 0, right: 0, bottom: 0,
              height: _priceBandHeight,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.black.withValues(alpha: 0),
                        AppColors.black.withValues(alpha: 0.5),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: AppSizes.small, bottom: AppSizes.small, right: 0,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: MBPriceValueLabel(
                  price: product.price,
                  size: MBPriceValueLabelSize.large,
                  color: AppColors.white,
                  alignment: MBPriceValueLabelAlignment.left,
                ),
              ),
            ),
            Positioned(
              bottom: 8, right: 8,
              child: MBFavoriteButton(
                isActive: product.isFavorite,
                defaultActive: product.isFavorite ?? false,
                background: true,
                onPressed: product.onFavoriteChanged,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
