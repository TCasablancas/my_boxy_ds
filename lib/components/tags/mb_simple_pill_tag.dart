import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBSimplePillTag extends StatefulWidget {
  const MBSimplePillTag({
    super.key,
    required this.title,
    this.onTap,
    this.isSelected,
    this.initiallySelected = false,
    this.onSelectedChanged,
  });

  final String title;
  final VoidCallback? onTap;
  final bool? isSelected;
  final bool initiallySelected;
  final ValueChanged<bool>? onSelectedChanged;

  static const _duration = Duration(milliseconds: 220);

  @override
  State<MBSimplePillTag> createState() => _MBSimplePillTagState();
}

class _MBSimplePillTagState extends State<MBSimplePillTag> {
  late bool _selected = widget.isSelected ?? widget.initiallySelected;

  bool get _isSelected => widget.isSelected ?? _selected;

  void _handleTap() {
    final next = !_isSelected;
    if (widget.isSelected == null) setState(() => _selected = next);
    widget.onSelectedChanged?.call(next);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final selected = _isSelected;
    final shape = BorderRadius.circular(AppSizes.medium);

    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: MBSimplePillTag._duration,
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryLight : Colors.transparent,
          borderRadius: shape,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: _handleTap,
            borderRadius: shape,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.medium, vertical: AppSizes.small
              ),
              child: AnimatedDefaultTextStyle(
                duration: MBSimplePillTag._duration,
                curve: Curves.easeOut,
                style: AppTextStyles.productSubtitle.copyWith(
                  color: selected ? AppColors.primaryDark : AppColors.grey600,
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  letterSpacing: -0.3,
                ),
                child: Text(widget.title),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
