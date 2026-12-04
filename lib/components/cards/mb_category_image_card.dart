import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBCategoryImageCard extends StatelessWidget {
  const MBCategoryImageCard({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
    this.isSelected = false,
    this.size,
  });

  final String title;
  final ImageProvider image;
  final VoidCallback? onTap;
  final bool isSelected;
  final double? size;

  static const double _selectedBorderWidth = 2;
  static const double _gradientAlpha = 0.65;

  @override
  Widget build(BuildContext context) {
    final card = Semantics(
      button: true,
      selected: isSelected,
      label: title,
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: AppRadius.allMedium,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.grey200),
            Image(
              image: image,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      AppColors.black.withValues(alpha: _gradientAlpha),
                      AppColors.black.withValues(alpha: 0),
                    ],
                    stops: const [0, 0.6],
                  ),
                ),
              ),
            ),
            Positioned(
              left: AppSizes.small,
              right: AppSizes.small,
              bottom: AppSizes.small,
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.snackBarTitle.copyWith(
                  color: AppColors.white,
                  height: 1.2,
                ),
              ),
            ),
            if (isSelected) ...[
              IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.allMedium,
                    border: Border.all(
                      color: AppColors.primaryDark,
                      width: _selectedBorderWidth,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: AppSizes.sm + AppSizes.xs,
                right: AppSizes.sm + AppSizes.xs,
                child: const _SelectedCheck(),
              ),
            ],
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );

    final size = this.size;
    if (size != null) {
      return SizedBox(width: size, height: size, child: card);
    }
    return AspectRatio(aspectRatio: 1, child: card);
  }
}

class _SelectedCheck extends StatelessWidget {
  const _SelectedCheck();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.lg,
      height: AppSizes.lg,
      decoration: const BoxDecoration(
        color: AppColors.primaryDark,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check,
        size: AppSizes.md + AppSizes.xs,
        color: AppColors.white,
      ),
    );
  }
}
