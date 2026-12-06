import 'package:flutter/material.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class MBBoxRoundedContainer extends StatelessWidget {

  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsetsGeometry? margin;
  final Color? background;
  final Border? border;
  final BorderRadius? borderRadius;
  final bool hasShadow;
  final Color? shadowColor;

  const MBBoxRoundedContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.background,
    this.border,
    this.borderRadius,
    this.hasShadow = false,
    this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(
        horizontal: AppSizes.medium, vertical: AppSizes.small
      ),
      margin: margin ?? EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: background ?? AppColors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        border: border,
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: shadowColor?.withAlpha(20) ?? AppColors.grey300,
                  spreadRadius: 2,
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
                BoxShadow(
                  color: shadowColor?.withAlpha(140) ?? AppColors.grey300,
                  spreadRadius: 2,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: child
    );
  }
}