import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/responsive/window_class.dart';
import 'package:rootlearn_stocks/core/theme/rl_spacing.dart';

class RlAdaptiveBody extends StatelessWidget {
  const new({
    required this.child,
    this.reading = false,
    this.secondary,
    super.key,
  });

  final Widget child;
  final bool reading;
  final Widget? secondary;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final window = windowClassOf(context);
    final padding = RLBreakpoints.screenPadding(width);
    final maxWidth = switch (window) {
      RLWindowClass.compact => double.infinity,
      RLWindowClass.medium =>
        reading ? RLBreakpoints.maxReading : RLBreakpoints.maxContent,
      RLWindowClass.expanded => RLBreakpoints.maxContent,
      RLWindowClass.large => RLBreakpoints.maxWide,
    };
    final hinge = _verticalHinge(context);
    final content = LayoutBuilder(
      builder: (context, constraints) {
        final width = maxWidth.isFinite
            ? maxWidth.clamp(0, constraints.maxWidth).toDouble()
            : constraints.maxWidth;
        return Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: width,
            height: constraints.maxHeight.isFinite
                ? constraints.maxHeight
                : null,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: child,
            ),
          ),
        );
      },
    );

    if (hinge != null && secondary != null) {
      return Row(
        children: [
          Expanded(child: content),
          SizedBox(width: hinge.bounds.width),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: secondary,
            ),
          ),
        ],
      );
    }

    if (hinge != null) {
      return Padding(
        padding: EdgeInsets.only(
          left: hinge.bounds.left > width / 2 ? 0 : hinge.bounds.width,
          right: hinge.bounds.left > width / 2 ? hinge.bounds.width : 0,
        ),
        child: content,
      );
    }

    if (window != RLWindowClass.compact && secondary != null) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: content),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: secondary,
            ),
          ),
        ],
      );
    }

    return content;
  }

  DisplayFeature? _verticalHinge(BuildContext context) {
    for (final feature in MediaQuery.displayFeaturesOf(context)) {
      final vertical =
          feature.bounds.height >= feature.bounds.width &&
          (feature.type == DisplayFeatureType.hinge ||
              feature.type == DisplayFeatureType.fold);
      if (vertical) return feature;
    }
    return null;
  }
}

int moduleGridColumns(BuildContext context) {
  return windowClassOf(context) == RLWindowClass.compact ? 1 : 2;
}
