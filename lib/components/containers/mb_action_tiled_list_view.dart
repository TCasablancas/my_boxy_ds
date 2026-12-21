import 'package:flutter/material.dart';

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
    return Column(children: items);
  }
}
