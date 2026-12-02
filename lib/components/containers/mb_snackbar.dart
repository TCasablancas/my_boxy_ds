import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:my_boxy_ds/components/buttons/mb_icon_btn.dart';
import 'package:my_boxy_ds/components/buttons/mb_pill_btn.dart';
import 'package:my_boxy_ds/components/containers/mb_box_rounded_container.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

enum MBSnackbarType {
  info(Icons.info_rounded, AppColors.focus),
  warning(Icons.error_rounded, AppColors.warning),
  success(Icons.check_circle_rounded, AppColors.success),
  error(Icons.cancel_rounded, AppColors.errorStrong);

  const MBSnackbarType(this.icon, this.color);

  final IconData icon;
  final Color color;
}

class MBSnackbarAction {
  const MBSnackbarAction({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;
}

class MBSnackbar extends StatelessWidget {
  const MBSnackbar({
    super.key,
    required this.title,
    this.description,
    this.type = MBSnackbarType.info,
    this.primaryAction,
    this.secondaryAction,
    this.onClose,
    this.progress,
  });

  final String title;
  final String? description;
  final MBSnackbarType type;
  final MBSnackbarAction? primaryAction;
  final MBSnackbarAction? secondaryAction;
  final VoidCallback? onClose;

  final Animation<double>? progress;

  static const defaultDuration = Duration(seconds: 6);
  static const _iconSize = 18.0;
  static const _progressHeight = 2.0;

  static MBSnackbarHandle? _current;

  static MBSnackbarHandle show(
    BuildContext context, {
    required String title,
    String? description,
    MBSnackbarType type = MBSnackbarType.info,
    MBSnackbarAction? primaryAction,
    MBSnackbarAction? secondaryAction,
    Duration duration = defaultDuration,
  }) {
    _current?._remove();
    final overlay = Overlay.of(context, rootOverlay: true);
    final handle = MBSnackbarHandle._();
    handle._entry = OverlayEntry(
      builder: (context) => _MBSnackbarHost(
        handle: handle,
        duration: duration,
        title: title,
        description: description,
        type: type,
        primaryAction: primaryAction,
        secondaryAction: secondaryAction,
      ),
    );
    _current = handle;
    overlay.insert(handle._entry!);
    return handle;
  }

  bool get _hasActions => primaryAction != null || secondaryAction != null;

  @override
  Widget build(BuildContext context) {
    final hasDescription = description != null && description!.isNotEmpty;
    return Semantics(
      liveRegion: true,
      container: true,
      child: MBBoxRoundedContainer(
        padding: EdgeInsets.zero,
        borderRadius: AppRadius.allLarge,
        border: Border.fromBorderSide(AppBorders.thin),
        hasShadow: true,
        child: ClipRRect(
          borderRadius: AppRadius.allLarge,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.medium, AppSizes.md, AppSizes.md, AppSizes.md,
                ),
                child: Row(
                  crossAxisAlignment: hasDescription
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  spacing: AppSizes.md,
                  children: [
                    Icon(type.icon, size: _iconSize, color: type.color),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppSizes.xs,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.snackBarTitle.copyWith(
                              color: AppColors.textPrimary,
                              letterSpacing: -0.3,
                            ),
                          ),
                          if (hasDescription)
                            Text(description!, style: AppTextStyles.description),
                        ],
                      ),
                    ),
                    if (_hasActions) _actions() else _closeButton(),
                  ],
                ),
              ),
              if (progress != null) _progressLine(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _closeButton() {
    return Semantics(
      button: true,
      label: 'Fechar',
      child: MBIconBtn(icon: LucideIcons.x, onTap: onClose),
    );
  }

  Widget _actions() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.small,
      children: [
        if (secondaryAction case final action?)
          MBPillBtn(
            text: action.label,
            color: AppColors.white,
            textColor: AppColors.textPrimary,
            borderColor: AppColors.borderStrong,
            onPressed: action.onPressed,
          ),
        if (primaryAction case final action?)
          MBPillBtn(
            text: action.label,
            color: AppColors.primaryLight,
            textColor: AppColors.primaryDark,
            borderColor: AppColors.primaryDark,
            onPressed: action.onPressed,
          ),
      ],
    );
  }

  Widget _progressLine() {
    return SizedBox(
      height: _progressHeight,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: progress!,
        builder: (context, child) => FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: progress!.value.clamp(0.0, 1.0),
          child: child,
        ),
        child: ColoredBox(color: type.color),
      ),
    );
  }
}

class MBSnackbarHandle {
  MBSnackbarHandle._();

  OverlayEntry? _entry;
  _MBSnackbarHostState? _host;

  bool get isActive => _entry != null;

  void dismiss() => _host?._dismiss();

  void _remove() {
    final entry = _entry;
    if (entry == null) return;
    _entry = null;
    _host = null;
    if (MBSnackbar._current == this) MBSnackbar._current = null;
    entry.remove();
  }
}

class _MBSnackbarHost extends StatefulWidget {
  const _MBSnackbarHost({
    required this.handle,
    required this.duration,
    required this.title,
    required this.description,
    required this.type,
    required this.primaryAction,
    required this.secondaryAction,
  });

  final MBSnackbarHandle handle;
  final Duration duration;
  final String title;
  final String? description;
  final MBSnackbarType type;
  final MBSnackbarAction? primaryAction;
  final MBSnackbarAction? secondaryAction;

  @override
  State<_MBSnackbarHost> createState() => _MBSnackbarHostState();
}

class _MBSnackbarHostState extends State<_MBSnackbarHost> with TickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
    reverseDuration: const Duration(milliseconds: 260),
  );
  late final AnimationController _timer = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(CurvedAnimation(
    parent: _entrance,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  ));
  late final Animation<double> _fade = CurvedAnimation(
    parent: _entrance,
    curve: Curves.easeOut,
    reverseCurve: Curves.easeIn,
  );
  late final Animation<double> _remaining = ReverseAnimation(_timer);

  bool _closing = false;

  @override
  void initState() {
    super.initState();
    widget.handle._host = this;
    _timer.addStatusListener((status) {
      if (status == AnimationStatus.completed) _dismiss();
    });
    _entrance.forward();
    _timer.forward();
  }

  Future<void> _dismiss() async {
    if (_closing || !mounted) return;
    _closing = true;
    _timer.stop();
    await _entrance.reverse().orCancel.catchError((_) {});
    widget.handle._remove();
  }

  MBSnackbarAction? _dismissing(MBSnackbarAction? action) => action == null
      ? null
      : MBSnackbarAction(
          label: action.label,
          onPressed: () {
            action.onPressed();
            _dismiss();
          },
        );

  @override
  void dispose() {
    _timer.dispose();
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.medium),
          child: SlideTransition(
            position: _slide,
            child: FadeTransition(
              opacity: _fade,
              child: Material(
                type: MaterialType.transparency,
                child: MBSnackbar(
                  title: widget.title,
                  description: widget.description,
                  type: widget.type,
                  primaryAction: _dismissing(widget.primaryAction),
                  secondaryAction: _dismissing(widget.secondaryAction),
                  onClose: _dismiss,
                  progress: _remaining,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
