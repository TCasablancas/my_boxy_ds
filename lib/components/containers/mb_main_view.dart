import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/buttons/mb_header_action_btn.dart';
import 'package:my_boxy_ds/components/menus/mb_flow_bottom_menu.dart';
import 'package:my_boxy_ds/my_boxy_ds.dart';

class MBMainView extends StatefulWidget {
  final String? viewTitle;
  final Widget? headerWidget;
  final bool? backButton;
  final IconData? backIcon;
  final Widget? header;
  final Widget child;
  final Color? backgroundColor;
  final List<MBSidebarItem>? sidebarItems;
  final List<Widget>? rightActions;
  final bool? hasAppBar;
  final bool? hasBottomMenu;
  final bool blurAppBarOnScroll;
  final bool extendBodyBehindTitleBar;
  final ScrollNotificationPredicate scrollNotificationPredicate;
  final VoidCallback? onStoreTap;
  final VoidCallback? onOrdersTap;
  final VoidCallback? onChatTap;
  final VoidCallback? onCartTap;
  final VoidCallback? onMenuTap;
  final Widget? bottomMenu;

  final int? cartItemsCount;
  final int notificationsCount;
  final Widget? floatingBottomMenu;
  final MBFloatingMenuController? floatingMenuController;
  final List<Widget>? footerActions;
  final EdgeInsets? footerPadding;
  final VoidCallback? onBackTap;
  final bool? hasFooterShadow;
  final Color? footerContainerShadow;

  const MBMainView({
    super.key,
    this.viewTitle,
    this.headerWidget,
    this.backButton,
    this.backIcon,
    this.header,
    required this.child,
    this.backgroundColor,
    this.sidebarItems,
    this.rightActions,
    this.hasAppBar,
    this.hasBottomMenu,
    this.blurAppBarOnScroll = false,
    this.extendBodyBehindTitleBar = false,
    this.scrollNotificationPredicate = defaultScrollNotificationPredicate,
    this.onStoreTap,
    this.onOrdersTap,
    this.onChatTap,
    this.onCartTap,
    this.onMenuTap,
    this.bottomMenu,
    this.cartItemsCount,
    this.notificationsCount = 0,
    this.floatingBottomMenu,
    this.floatingMenuController,
    this.footerActions,
    this.footerPadding,
    this.onBackTap,
    this.hasFooterShadow,
    this.footerContainerShadow,
  });

  static const double titleBarFadeHeight = 24;

  static double topInset(BuildContext context) => MediaQuery.viewPaddingOf(context).top + kToolbarHeight;

  @override
  State<MBMainView> createState() => _MBMainViewState();
}

class _MBMainViewState extends State<MBMainView> {
  final sidebarController = MBSidebarController();
  late final MBFloatingMenuController _floatingMenuController =
      widget.floatingMenuController ?? MBFloatingMenuController();
  bool _isAppBarScrolled = false;
  bool _displayBottomDisclaimer = false;

  static const List<({double bottom, double sigma})> _titleBarBlurSteps = [
    (bottom: 0.85, sigma: 0.8),
    (bottom: 0.7, sigma: 1.6),
    (bottom: 0.55, sigma: 3.0),
  ];

  bool get _hasAppBar => widget.hasAppBar ?? true;

  bool get _blurOnScroll => _hasAppBar && (widget.blurAppBarOnScroll || widget.viewTitle != null);

  bool get _extendsBehindTitleBar => _blurOnScroll && widget.extendBodyBehindTitleBar && widget.header == null;

  bool _handleScrollNotification(ScrollNotification notification) {
    if (!_blurOnScroll ||
        !widget.scrollNotificationPredicate(notification) ||
        notification.metrics.axis != Axis.vertical) {
      return false;
    }

    final isScrolled = notification.metrics.pixels > 0;
    if (isScrolled != _isAppBarScrolled) {
      setState(() => _isAppBarScrolled = isScrolled);
    }

    final metrics = notification.metrics;
    final reachedBottom = metrics.maxScrollExtent > 0 && metrics.pixels >= metrics.maxScrollExtent;
    if (reachedBottom != _displayBottomDisclaimer) {
      setState(() {
        _displayBottomDisclaimer = reachedBottom;
      });
    }

    return false;
  }

  Widget _titleBarBlur(Color backgroundColor) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Builder(builder: (context) => _titleBarBlurLayers(context, backgroundColor)),
    );
  }

  Widget _titleBarBlurLayers(BuildContext context, Color backgroundColor) {
    final height = MBMainView.topInset(context) + MBMainView.titleBarFadeHeight;
    return SizedBox(
      height: height,
      child: IgnorePointer(
        child: AnimatedOpacity(
          key: const ValueKey('mb-title-bar-blur'),
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
          opacity: _isAppBarScrolled ? 1 : 0,
          child: BackdropGroup(
            child: Stack(
              children: [
                for (var i = 0; i < _titleBarBlurSteps.length; i++)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: height * _titleBarBlurSteps[i].bottom,
                    child: ClipRect(
                      child: BackdropFilter.grouped(
                        filter: ImageFilter.blur(
                          sigmaX: _titleBarBlurSteps[i].sigma,
                          sigmaY: _titleBarBlurSteps[i].sigma,
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    sidebarController.dispose();
    if (widget.floatingMenuController == null) {
      _floatingMenuController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? AppColors.lightBackground;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: widget.hasAppBar ?? true
          ? AppBar(
              title: widget.viewTitle != null
                  ? Text(widget.viewTitle!, style: AppTextStyles.appBarTitle)
                  : widget.headerWidget,
              automaticallyImplyLeading: false,
              leading: widget.backButton != false && widget.hasAppBar != false
                  ? Container(
                      margin: const EdgeInsets.only(left: 16.0),
                      alignment: Alignment.centerLeft,
                      child: MBHeaderActionBtn(
                        icon: widget.backIcon ?? Icons.arrow_back,
                        onTap: widget.onBackTap ?? () => Navigator.of(context).pop(),
                      ),
                    )
                  : const SizedBox.shrink(),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Row(children: widget.rightActions ?? []),
                ),
              ],
              backgroundColor: _blurOnScroll ? Colors.transparent : backgroundColor,
              elevation: _blurOnScroll ? 0 : null,
              scrolledUnderElevation: _blurOnScroll ? 0 : null,
              surfaceTintColor: _blurOnScroll ? Colors.transparent : null,
              forceMaterialTransparency: _blurOnScroll,
            )
          : null,
      resizeToAvoidBottomInset: true,
      backgroundColor: backgroundColor,
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScrollNotification,
        child: MBCollapsibleSidebar(
          controller: sidebarController,
          items: widget.sidebarItems ?? [],
          child: Stack(
            children: [
              SafeArea(
                top: !_extendsBehindTitleBar,
                child: Column(
                  children: [
                    widget.header ?? const SizedBox.shrink(),
                    Expanded(child: widget.child),
                  ],
                ),
              ),
              if (_blurOnScroll) _titleBarBlur(backgroundColor),
              if (widget.floatingBottomMenu != null)
                Positioned.fill(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _floatingMenuController,
                    builder: (context, isVisible, child) {
                      return MBFlowBottomMenu(
                        isVisible: isVisible,
                        onDismiss: _floatingMenuController.close,
                        child: child!,
                      );
                    },
                    child: widget.floatingBottomMenu!,
                  ),
                ),
              if (widget.hasBottomMenu ?? true)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child:
                      widget.bottomMenu ??
                      MBBottomFixedMenu(
                        onStoreTap: widget.onStoreTap,
                        onOrdersTap: widget.onOrdersTap,
                        onChatTap: widget.onChatTap,
                        onCartTap: widget.onCartTap,
                        cartItemsCount: widget.cartItemsCount,
                        notificationsCount: widget.notificationsCount,
                        onMenuTap: widget.onMenuTap ?? _floatingMenuController.toggle,
                      ),
                ),
            ],
          ),
        ),
      ),
      persistentFooterButtons: widget.footerActions != null ? [_buildFooterActions()] : null,
      persistentFooterDecoration: BoxDecoration(
        color: backgroundColor,
        boxShadow: [
          BoxShadow(
            color: widget.footerContainerShadow ?? Colors.grey.withAlpha(60),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        border: null,
      ),
    );
  }

  Widget _buildFooterActions() {
    return Padding(
      padding: widget.footerPadding ?? EdgeInsets.all(0.0),
      child: Column(spacing: 16, crossAxisAlignment: CrossAxisAlignment.center, children: widget.footerActions!),
    );
  }
}
