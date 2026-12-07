import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

import '../containers/mb_box_rounded_container.dart';
import '../labels/mb_title_subtitled_label.dart';

class MBCategoryHeroCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badgeText;
  final String imageUrl;
  final VoidCallback? onTap;

  const MBCategoryHeroCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.allXLarge,
      child: MBBoxRoundedContainer(
        padding: EdgeInsets.all(AppSizes.small),
        child: Column(
          spacing: AppSizes.small,
          children: [
            Row(
              spacing: AppSizes.medium,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: SizedBox(
                    width: 46, height: 46,
                    child: imageUrl.isEmpty
                        ? const ColoredBox(color: AppColors.grey100)
                        : Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.grey100),
                          ),
                  ),
                ),
                Expanded(
                  child: MBTitleSubtitled(
                    title: title,
                    description: subtitle,
                  )
                )
              ],
            ),
          ],
        ),
      )
    );
  }
}
