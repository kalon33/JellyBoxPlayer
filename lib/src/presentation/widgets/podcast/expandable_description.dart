import 'package:flutter/material.dart';
import 'package:jplayer/src/l10n/intl_message.dart';

/// A description clipped to [collapsedLines] lines, with a "Read more" /
/// "Show less" toggle when the text does not fit. The text can also be
/// selected, so long show notes can be copied.
class ExpandableDescription extends StatefulWidget {
  const ExpandableDescription({
    required this.text,
    this.collapsedLines = 3,
    this.style,
    super.key,
  });

  final String text;
  final int collapsedLines;
  final TextStyle? style;

  @override
  State<ExpandableDescription> createState() => _ExpandableDescriptionState();
}

class _ExpandableDescriptionState extends State<ExpandableDescription> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? DefaultTextStyle.of(context).style;
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: widget.collapsedLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;
        painter.dispose();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: style,
              maxLines: _expanded ? null : widget.collapsedLines,
              overflow: _expanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
            ),
            if (overflows)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: InkWell(
                  onTap: () => setState(() => _expanded = !_expanded),
                  child: Text(
                    context.tr(_expanded ? 'Show less' : 'Read more'),
                    style: TextStyle(
                      fontSize: (style.fontSize ?? 14),
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
