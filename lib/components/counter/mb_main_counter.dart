import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

import '../../ui/design_tokens/design_tokens.dart';
import '../buttons/mb_icon_btn.dart';

class MBMainCounter extends StatefulWidget {
  final int count;
  final MainAxisAlignment? alignment;
  final double? counterSize;
  final ValueChanged<int> onChanged;
  final VoidCallback? onRemove;

  const MBMainCounter({
    super.key,
    required this.count,
    this.alignment,
    this.counterSize,
    required this.onChanged,
    this.onRemove,
  }) : assert(count >= 0);

  @override
  State<MBMainCounter> createState() => _MBMainCounterState();
}

class _MBMainCounterState extends State<MBMainCounter> {
  var _travelDirection = 1.0;

  @override
  void didUpdateWidget(MBMainCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count != oldWidget.count) {
      _travelDirection = widget.count > oldWidget.count ? 1.0 : -1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final countStyle = AppTextStyles.priceInstallment.copyWith(
      letterSpacing: -0.5,
      fontWeight: FontWeight.bold,
      fontSize: widget.counterSize ?? AppTextStyles.priceInstallment.fontSize,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.md,
        vertical: AppSizes.small,
      ),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(AppSizes.small),
      ),
      child: Row(
        spacing: AppSizes.medium,
        mainAxisAlignment: widget.alignment ?? MainAxisAlignment.center,
        children: [
          (widget.count == 1 && widget.onRemove != null)
            ? MBIconBtn(
              icon: LucideIcons.trash,
              size: AppSizes.lg,
              color: AppColors.error,
              onTap: widget.onRemove,
            )
            : MBIconBtn(
              icon: LucideIcons.minus,
              size: AppSizes.lg,
              color: AppColors.grey500,
              onTap: widget.count > 0 ? () => widget.onChanged(widget.count - 1) : null,
            ),
          Stack(
            alignment: Alignment.center,
            children: [
              Opacity(opacity: 0, child: Text('00', style: countStyle)),
              ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    final isIncoming = child.key == ValueKey<int>(widget.count);
                    final beginOffset = isIncoming
                        ? Offset(0, _travelDirection)
                        : Offset(0, -_travelDirection);

                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: beginOffset,
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    widget.count.toString(),
                    key: ValueKey<int>(widget.count),
                    textAlign: TextAlign.center,
                    style: countStyle.copyWith(
                      color: widget.count > 0 ? AppColors.focus : AppColors.grey500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          MBIconBtn(
            icon: LucideIcons.plus,
            size: AppSizes.lg,
            color: AppColors.grey500,
            onTap: () => widget.onChanged(widget.count + 1),
          ),
        ],
      ),
    );
  }
}
