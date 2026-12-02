import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

import 'mb_button_tokens.dart';

class MBFavoriteIconButton extends StatefulWidget {
  final bool? isActive;
  final bool defaultActive;
  final ValueChanged<bool>? onPressed;

  const MBFavoriteIconButton({
    super.key,
    this.isActive,
    this.defaultActive = false,
    this.onPressed,
  });

  @override
  State<MBFavoriteIconButton> createState() => _MBFavoriteIconButtonState();
}

class _MBFavoriteIconButtonState extends State<MBFavoriteIconButton>
    with SingleTickerProviderStateMixin {
  late bool _internalActive = widget.defaultActive;
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final Animation<double> _bump = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(begin: 1.0, end: 1.3).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 1.3, end: 0.9).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 30,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 0.9, end: 1.0).chain(CurveTween(curve: Curves.easeOut)),
      weight: 30,
    ),
  ]).animate(_controller);

  static const _iconSize = 16.0;
  static const _travel = 1.0;

  bool get _isActive => widget.isActive ?? _internalActive;

  @override
  void didUpdateWidget(covariant MBFavoriteIconButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.defaultActive != widget.defaultActive &&
        widget.isActive == null) {
      _internalActive = widget.defaultActive;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePressed() {
    final nextActive = !_isActive;
    if (widget.isActive == null) {
      setState(() => _internalActive = nextActive);
    }
    _controller.forward(from: 0);
    widget.onPressed?.call(nextActive);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _handlePressed,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ScaleTransition(
          scale: _bump,
          child: SizedBox.square(
            dimension: _iconSize,
            child: ClipRect(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.center,
                  children: [...previous, ?current],
                ),
                transitionBuilder: (child, animation) {
                  final incoming = child.key == ValueKey(_isActive);
                  final begin = Offset(0, incoming ? _travel : -_travel);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(begin: begin, end: Offset.zero).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Opacity(
                  key: ValueKey(_isActive),
                  opacity: _isActive ? 1 : .7,
                  child: Icon(
                    _isActive ? Icons.favorite_rounded : LucideIcons.heart_plus,
                    size: _iconSize,
                    color: _isActive
                        ? MBButtonColors.mainRed
                        : MBButtonColors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
