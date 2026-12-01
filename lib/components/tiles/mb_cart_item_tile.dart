import 'package:flutter/material.dart';

import '../../ui/design_tokens/design_tokens.dart';
import '../buttons/mb_icon_btn.dart';
import '../counter/mb_main_counter.dart';
import '../labels/mb_cutted_price_label.dart';
import '../labels/mb_price_value_label.dart';
import '../mb_separator.dart';
import '../selectors/mb_main_selector.dart';

import 'package:flutter_lucide/flutter_lucide.dart';

class MBCartItemTile extends StatefulWidget {
  final String imgUrl;
  final String title;
  final double price;
  final double? oldPrice;
  final int count;
  final ValueChanged<int> onCountChanged;
  final VoidCallback? onTapMore;
  final bool isSelected;
  final ValueChanged<int> onSelectionChanged;
  final VoidCallback? onRemove;

  const MBCartItemTile({
    super.key,
    required this.imgUrl,
    required this.title,
    required this.price,
    this.oldPrice,
    required this.count,
    required this.onCountChanged,
    this.onTapMore,
    required this.isSelected,
    required this.onSelectionChanged,
    this.onRemove,
  }) : assert(count >= 0);

  @override
  State<MBCartItemTile> createState() => _MBCartItemTileState();
}

class _MBCartItemTileState extends State<MBCartItemTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _removeController;
  late final CurvedAnimation _removeAnimation;

  @override
  void initState() {
    super.initState();
    _removeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _removeAnimation = CurvedAnimation(
      parent: _removeController,
      curve: Curves.easeInOut,
    );
    _removeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onRemove?.call();
      }
    });
  }

  @override
  void dispose() {
    _removeController.dispose();
    super.dispose();
  }

  void _remove() {
    if (!_removeController.isAnimating) {
      _removeController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: ReverseAnimation(_removeAnimation),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(1, 0),
        ).animate(_removeAnimation),
        child: SizeTransition(
          sizeFactor: ReverseAnimation(_removeAnimation),
          axis: Axis.horizontal,
          alignment: AlignmentDirectional.centerStart,
          child: Column(
            spacing: AppSizes.sm,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                margin: EdgeInsets.only(top: AppSizes.sm),
                child: GestureDetector(
                  onTap: () => widget.onSelectionChanged(widget.count),
                  child: Row(
                    spacing: AppSizes.small,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: MBMainSelector(
                          value: widget.isSelected ? 'on' : 'off',
                          onChange: () => widget.onSelectionChanged(widget.count),
                        ),
                      ),
                      SizedBox(
                        width: 42,
                        height: 42,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(AppSizes.small),
                          child: widget.imgUrl.isEmpty
                            ? const SizedBox.shrink()
                            : Image.network(widget.imgUrl, fit: BoxFit.cover),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          spacing: AppSizes.small,
                          children: [
                            Row(
                              spacing: AppSizes.medium,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.grey900,
                                      height: 1.2,
                                      letterSpacing: -0.5
                                    ),
                                  ),
                                ),
                                MBIconBtn(
                                  icon: LucideIcons.ellipsis,
                                  onTap: widget.onTapMore,
                                ),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  spacing: AppSizes.small,
                                  children: [
                                    MBPriceValueLabel(
                                      price: widget.price.toString(),
                                    ),
                                    if (widget.oldPrice != null)
                                      MBCuttedPriceLabel(
                                        price: widget.oldPrice ?? 0.0,
                                      ),
                                  ],
                                ),
                                Spacer(),
                                MBMainCounter(
                                  count: widget.count,
                                  onChanged: widget.onCountChanged,
                                  onRemove: _remove,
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
              MBSeparator(color: AppColors.grey300, margin: AppSizes.sm),
            ],
          ),
        ),
      ),
    );
  }
}
