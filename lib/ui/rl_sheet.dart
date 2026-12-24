import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';
import 'package:rootlearn_stocks/ui/rl_icon.dart';

class RlBottomSheet extends StatelessWidget {
  const new({
    required this.child,
    this.title,
    this.onClose,
    this.ticket = false,
    super.key,
  });

  final Widget child;
  final String? title;
  final VoidCallback? onClose;
  final bool ticket;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final radius = ticket ? context.rlRadii.sheet : context.rlRadii.sheetLg;
    return Material(
      color: colors.bg.withValues(alpha: 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.sheet,
          borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
          border: Border(top: BorderSide(color: colors.borderStrong)),
          boxShadow: context.rlShadows.sheet,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            RLComponents.sheetPadH,
            RLComponents.sheetPadTop,
            RLComponents.sheetPadH,
            RLComponents.sheetPadBottom +
                MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: RLComponents.sheetHandleWidth,
                  height: RLComponents.sheetHandleHeight,
                  decoration: BoxDecoration(
                    color: colors.borderStrong,
                    borderRadius: context.rlRadii.pillRadius,
                  ),
                ),
              ),
              if (title != null || onClose != null) ...[
                SizedBox(height: context.rlSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Text(title ?? '', style: context.rlText.titleSm),
                    ),
                    if (onClose != null)
                      RlIconButton(
                        asset: RlIcons.close,
                        onPressed: onClose,
                        semanticLabel: 'Close',
                      ),
                  ],
                ),
              ],
              SizedBox(height: context.rlSpacing.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showRlBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  String? title,
  bool ticket = false,
}) {
  final colors = context.rlColors;
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bg.withValues(alpha: 0),
    barrierColor: colors.scrim,
    builder: (sheetContext) {
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: RLComponents.glassBlurScrim,
          sigmaY: RLComponents.glassBlurScrim,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: RlBottomSheet(
            title: title,
            ticket: ticket,
            onClose: () => Navigator.of(sheetContext).pop(),
            child: child,
          ),
        ),
      );
    },
  );
}

class RlDialog extends StatelessWidget {
  const new({
    required this.title,
    required this.body,
    this.primaryLabel,
    this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
    super.key,
  });

  final String title;
  final String body;
  final String? primaryLabel;
  final VoidCallback? onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: RLComponents.dialogMaxWidth),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.sheet,
          borderRadius: BorderRadius.circular(context.rlRadii.sheet),
          border: Border.all(color: colors.borderStrong),
          boxShadow: context.rlShadows.floating,
        ),
        child: Padding(
          padding: const EdgeInsets.all(RLComponents.dialogPad),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: context.rlText.titleSm),
              SizedBox(height: context.rlSpacing.sm),
              Text(
                body,
                style: context.rlText.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              if (primaryLabel != null) ...[
                SizedBox(height: context.rlSpacing.lg),
                RlPrimaryButton(label: primaryLabel!, onPressed: onPrimary),
              ],
              if (secondaryLabel != null) ...[
                SizedBox(height: context.rlSpacing.sm),
                RlSecondaryButton(
                  label: secondaryLabel!,
                  onPressed: onSecondary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showRlDialog<T>({
  required BuildContext context,
  required String title,
  required String body,
  String? primaryLabel,
  String? secondaryLabel,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: context.rlColors.scrim,
    builder: (dialogContext) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(dialogContext.rlSpacing.xl),
          child: RlDialog(
            title: title,
            body: body,
            primaryLabel: primaryLabel,
            onPrimary: () => Navigator.of(dialogContext).pop(),
            secondaryLabel: secondaryLabel,
            onSecondary: () => Navigator.of(dialogContext).pop(),
          ),
        ),
      );
    },
  );
}

class RlToast extends StatelessWidget {
  const new({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.rlColors.sheet,
        borderRadius: BorderRadius.circular(context.rlRadii.xl),
        border: Border.all(color: context.rlColors.borderStrong),
        boxShadow: context.rlShadows.floating,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: RLComponents.toastPadH,
          vertical: RLComponents.toastPadV,
        ),
        child: Text(
          message,
          style: context.rlText.bodySm.copyWith(
            color: context.rlColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

void showRlToast(BuildContext context, String message) {
  final overlay = Overlay.of(context);
  final motion = context.rlMotion;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (overlayContext) {
      return Positioned(
        left: overlayContext.rlSpacing.xl,
        right: overlayContext.rlSpacing.xl,
        bottom:
            overlayContext.rlSpacing.giant +
            MediaQuery.paddingOf(overlayContext).bottom,
        child: _ToastEntrance(child: RlToast(message: message)),
      );
    },
  );
  overlay.insert(entry);
  unawaited(
    Future<void>.delayed(motion.toast, () {
      if (entry.mounted) entry.remove();
    }),
  );
}

class _ToastEntrance extends StatefulWidget {
  const new({required this.child});

  final Widget child;

  @override
  State<_ToastEntrance> createState() => _ToastEntranceState();
}

class _ToastEntranceState extends State<_ToastEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration = RLMotion.respectMotion(
      context,
      context.rlMotion.pop,
    );
    if (_controller.value == 0) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: RLMotion.reduced(context)
          ? widget.child
          : SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, 0.2),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: context.rlMotion.spring,
                    ),
                  ),
              child: widget.child,
            ),
    );
  }
}
