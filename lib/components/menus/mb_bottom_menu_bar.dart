import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBBottomMenuBar extends StatelessWidget {
  const MBBottomMenuBar({
    super.key,
    required this.leading,
    required this.trailing,
    this.backgroundColor = AppColors.grey300,
  });

  final List<Widget> leading;
  final List<Widget> trailing;
  final Color backgroundColor;

  static const double fadeHeight = 48;
  static const double buttonAreaHeight = 80;
  static const double height = fadeHeight + buttonAreaHeight;
  static const List<({double top, double sigma})> _blurSteps = [
    (top: 0.15, sigma: 0.8),
    (top: 0.3, sigma: 1.6),
    (top: 0.45, sigma: 3.0),
  ];

  static const double _minSystemButtonsHeight = 40;

  static double systemButtonsInset(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.android) return 0;
    final inset = MediaQuery.paddingOf(context).bottom;
    return inset >= _minSystemButtonsHeight ? inset : 0;
  }

  @override
  Widget build(BuildContext context) {
    final systemInset = systemButtonsInset(context);
    final barHeight = height + systemInset;

    return SizedBox(
      height: barHeight,
      child: BackdropGroup(
        child: Stack(
          children: [
            for (var i = 0; i < _blurSteps.length; i++)
              Positioned(
                top: barHeight * _blurSteps[i].top,
                left: 0,
                right: 0,
                bottom: i + 1 < _blurSteps.length ? barHeight * (1 - _blurSteps[i + 1].top) : 0,
                child: IgnorePointer(
                  child: ClipRect(
                    child: BackdropFilter.grouped(
                      filter: ImageFilter.blur(sigmaX: _blurSteps[i].sigma, sigmaY: _blurSteps[i].sigma),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.25, 0.55, 1.0],
                      colors: [
                        backgroundColor.withValues(alpha: 0.0),
                        backgroundColor.withValues(alpha: 0.3),
                        backgroundColor.withValues(alpha: 0.7),
                        backgroundColor.withValues(alpha: 0.88),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: systemInset,
              height: buttonAreaHeight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSizes.medium, 0, AppSizes.medium, AppSizes.medium),
                child: Row(
                  children: [
                    Row(key: const ValueKey('mb-bottom-menu-leading'), spacing: AppSizes.small, children: leading),
                    const Spacer(),
                    Row(key: const ValueKey('mb-bottom-menu-trailing'), spacing: AppSizes.small, children: trailing),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MBBottomMenuIconButton extends StatelessWidget {
  const MBBottomMenuIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor = AppColors.primary,
    this.backgroundColor = AppColors.white,
    this.size = 44,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color backgroundColor;
  final double size;
  final int badgeCount;

  static const double _badgeSize = 20;
  static const double _badgeOffset = -4;

  String get _badgeText => badgeCount > 99 ? '99+' : '$badgeCount';

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: badgeCount > 0 ? '$label, $_badgeText' : label,
      excludeSemantics: true,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          MBRoundedIconButton(
            icon: icon,
            iconColor: iconColor,
            backgroundColor: backgroundColor,
            width: size,
            height: size,
            onPressed: () => onTap?.call(),
          ),
          if (badgeCount > 0)
            Positioned(
              top: _badgeOffset,
              right: _badgeOffset,
              child: IgnorePointer(child: _badge()),
            ),
        ],
      ),
    );
  }

  Widget _badge() {
    return Container(
      constraints: const BoxConstraints(minWidth: _badgeSize),
      height: _badgeSize,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppRadius.allFull,
      ),
      child: Text(
        _badgeText,
        textScaler: TextScaler.noScaling,
        style: AppTextStyles.labelSmall.copyWith(color: AppColors.white, height: 1),
      ),
    );
  }
}
