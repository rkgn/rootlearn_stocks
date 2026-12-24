import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';

class ConceptSortDrill extends StatefulWidget {
  const new({
    required this.drill,
    required this.locked,
    required this.onSubmit,
    super.key,
  });

  final LessonDrill drill;
  final bool locked;
  final ValueChanged<String> onSubmit;

  @override
  State<ConceptSortDrill> createState() => _ConceptSortDrillState();
}

class _ConceptSortDrillState extends State<ConceptSortDrill> {
  final Map<String, String> _placed = <String, String>{};
  String? _selected;

  void _place(String itemId, String category) {
    if (widget.locked) return;
    setState(() {
      _placed[itemId] = category;
      _selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final remaining = widget.drill.sortItems
        .where((item) => !_placed.containsKey(item.id))
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Drag an item into a lane, or tap an item then tap its lane.',
          style: context.rlText.caption.copyWith(color: colors.textMuted),
        ),
        SizedBox(height: context.rlSpacing.sm),
        for (final item in remaining)
          Padding(
            padding: EdgeInsets.only(bottom: context.rlSpacing.sm),
            child: Draggable<String>(
              data: item.id,
              maxSimultaneousDrags: widget.locked ? 0 : 1,
              feedback: Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(context.rlRadii.lg),
                child: Padding(
                  padding: EdgeInsets.all(context.rlSpacing.md),
                  child: Text(item.text, style: context.rlText.bodySm),
                ),
              ),
              childWhenDragging: Opacity(
                opacity: 0.35,
                child: _Chip(label: item.text, selected: false),
              ),
              child: _Chip(
                label: item.text,
                selected: _selected == item.id,
                onTap: widget.locked
                    ? null
                    : () => setState(() => _selected = item.id),
              ),
            ),
          ),
        for (final category in widget.drill.categories) ...[
          SizedBox(height: context.rlSpacing.sm),
          DragTarget<String>(
            onWillAcceptWithDetails: (_) => !widget.locked,
            onAcceptWithDetails: (details) => _place(details.data, category),
            builder: (context, candidate, rejected) {
              final hovering = candidate.isNotEmpty;
              return GestureDetector(
                onTap: widget.locked || _selected == null
                    ? null
                    : () => _place(_selected!, category),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: hovering
                        ? colors.brandOverlaySubtle
                        : colors.surface,
                    borderRadius: BorderRadius.circular(context.rlRadii.lg),
                    border: Border.all(
                      color: hovering ? colors.brand : colors.borderStrong,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(context.rlSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category,
                          style: context.rlText.overline.copyWith(
                            color: colors.brandSoft,
                          ),
                        ),
                        for (final item in widget.drill.sortItems)
                          if (_placed[item.id] == category)
                            Padding(
                              padding: EdgeInsets.only(
                                top: context.rlSpacing.xs,
                              ),
                              child: Text(
                                item.text,
                                style: context.rlText.bodySm,
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
        SizedBox(height: context.rlSpacing.md),
        RlPrimaryButton(
          label: 'Check sort',
          enabled:
              !widget.locked && _placed.length == widget.drill.sortItems.length,
          onPressed:
              !widget.locked && _placed.length == widget.drill.sortItems.length
              ? () => widget.onSubmit(_encode(_placed))
              : null,
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const new({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? colors.brandOverlaySubtle : colors.surface,
          borderRadius: BorderRadius.circular(context.rlRadii.lg),
          border: Border.all(
            color: selected ? colors.brand : colors.borderStrong,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.rlSpacing.md),
          child: Text(label, style: context.rlText.bodySm),
        ),
      ),
    );
  }
}

String encodeSort(Map<String, String> placed) => _encode(placed);

Map<String, String> decodeSort(String raw) {
  final out = <String, String>{};
  if (raw.isEmpty) return out;
  for (final part in raw.split('|')) {
    final split = part.split('=');
    if (split.length == 2) out[split[0]] = split[1];
  }
  return out;
}

String _encode(Map<String, String> placed) {
  final keys = placed.keys.toList()..sort();
  return keys.map((key) => '$key=${placed[key]}').join('|');
}
