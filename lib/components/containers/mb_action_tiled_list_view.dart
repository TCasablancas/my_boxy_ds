import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';
import '../mb_separator.dart';
import '../tiles/mb_light_item_tile.dart';

class MBActionTiledListView extends StatelessWidget {

  const MBActionTiledListView({
    super.key,
    this.sectionTitle,
    required this.items,
    this.padding,
    this.borderColor,
    this.onTap,
  });

  final String? sectionTitle;
  final List<MBLightItemTile> items;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map(
        (item) => Column(
          children: [
            item,
            if (item != items.last)
              MBSeparator(color: AppColors.grey200,),
          ],
        )
      ).toList()
    );
  }
}
