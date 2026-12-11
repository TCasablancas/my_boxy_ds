import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBToggleSwitch extends StatelessWidget {
  const MBToggleSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor = AppColors.primary,
    this.inactiveColor = AppColors.grey400,
    this.trackColor = AppColors.grey200,
    this.activeIcon = LucideIcons.check,
    this.inactiveIcon = LucideIcons.x,
    this.iconColor = AppColors.white,
    this.width = 52,
    this.height = 30,
    this.thumbPadding = 3,
    this.duration = const Duration(milliseconds: 320),
    this.curve = Curves.easeInOutCubic,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final Color trackColor;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final Color iconColor;
  final double width;
  final double height;
  final double thumbPadding;
  final Duration duration;
  final Curve curve;

  bool get _enabled => onChanged != null;

  @override
  Widget build(BuildContext context) {
    final thumbSize = height - thumbPadding * 2;

    return Semantics(
      toggled: value,
      enabled: _enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _enabled ? () => onChanged!(!value) : null,
        child: AnimatedOpacity(
          opacity: _enabled ? 1 : 0.5,
          duration: duration,
          child: Container(
            width: width,
            height: height,
            padding: EdgeInsets.all(thumbPadding),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: AppRadius.allMedium,
            ),
            child: AnimatedAlign(
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              duration: duration,
              curve: curve,
              child: _MBToggleSwitchThumb(
                size: thumbSize,
                value: value,
                color: value ? activeColor : inactiveColor,
                activeIcon: activeIcon,
                inactiveIcon: inactiveIcon,
                iconColor: iconColor,
                duration: duration,
                curve: curve,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MBToggleSwitchThumb extends StatelessWidget {
  const _MBToggleSwitchThumb({
    required this.size,
    required this.value,
    required this.color,
    required this.activeIcon,
    required this.inactiveIcon,
    required this.iconColor,
    required this.duration,
    required this.curve,
  });

  final double size;
  final bool value;
  final Color color;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final Color iconColor;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.6;

    return AnimatedContainer(
      width: size,
      height: size,
      duration: duration,
      curve: curve,
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.allSmall,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedOpacity(
            opacity: value ? 0 : 1,
            duration: duration,
            curve: curve,
            child: Icon(inactiveIcon, size: iconSize, color: iconColor),
          ),
          AnimatedOpacity(
            opacity: value ? 1 : 0,
            duration: duration,
            curve: curve,
            child: Icon(activeIcon, size: iconSize, color: iconColor),
          ),
        ],
      ),
    );
  }
}
