import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBRatingStarsButton extends StatefulWidget {
  const MBRatingStarsButton({
    super.key,
    required this.rating,
    this.onChanged,
    this.maxStars = 5,
    this.size = 40,
    this.color = AppColors.warning,
    this.emptyColor = AppColors.grey300,
    this.stepDuration = const Duration(milliseconds: 160),
  }) : assert(maxStars > 0),
       assert(rating >= 0 && rating <= maxStars);

  final int rating;
  final ValueChanged<int>? onChanged;
  final int maxStars;
  final double size;
  final Color color;
  final Color emptyColor;
  final Duration stepDuration;

  @override
  State<MBRatingStarsButton> createState() => _MBRatingStarsButtonState();
}

class _MBRatingStarsButtonState extends State<MBRatingStarsButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    lowerBound: 0,
    upperBound: widget.maxStars.toDouble(),
    value: widget.rating.toDouble(),
  );

  @override
  void didUpdateWidget(covariant MBRatingStarsButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rating != widget.rating) _animateToRating();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateToRating() {
    final target = widget.rating.toDouble();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = target;
      return;
    }
    final steps = math.max(1.0, (target - _controller.value).abs());
    _controller.animateTo(
      target,
      duration: widget.stepDuration * steps,
      curve: Curves.easeInOut,
    );
  }

  void _select(int rating) {
    HapticFeedback.selectionClick();
    widget.onChanged?.call(rating);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onChanged != null;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var star = 1; star <= widget.maxStars; star++)
          Flexible(
            child: Semantics(
              button: true,
              enabled: enabled,
              selected: star == widget.rating,
              label: star == 1 ? '1 estrela' : '$star estrelas',
              onTap: enabled ? () => _select(star) : null,
              excludeSemantics: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: enabled ? () => _select(star) : null,
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.sm),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, _) => _Star(
                        fill: (_controller.value - star + 1).clamp(0.0, 1.0),
                        size: widget.size,
                        color: widget.color,
                        emptyColor: widget.emptyColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Star extends StatelessWidget {
  const _Star({
    required this.fill,
    required this.size,
    required this.color,
    required this.emptyColor,
  });

  final double fill;
  final double size;
  final Color color;
  final Color emptyColor;

  static const _bump = 0.18;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1 + _bump * math.sin(math.pi * fill),
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          children: [
            Icon(Icons.star_rounded, size: size, color: emptyColor),
            ClipRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: fill,
                child: Icon(Icons.star_rounded, size: size, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
