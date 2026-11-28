import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

class SearchHighlightedText extends StatelessWidget {
  const new({
    required this.text,
    required this.query,
    required this.style,
    this.maxLines,
    this.overflow,
    super.key,
  });

  final String text;
  final String query;
  final TextStyle style;
  final int? maxLines;
  final TextOverflow? overflow;

  List<TextSpan> _buildSpans({
    required FThemeData theme,
    required String source,
    required String normalizedQuery,
  }) {
    if (normalizedQuery.isEmpty) {
      return [TextSpan(text: source, style: style)];
    }

    final lowerSource = source.toLowerCase();
    final spans = <TextSpan>[];
    var start = 0;

    while (start < source.length) {
      final matchIndex = lowerSource.indexOf(normalizedQuery, start);
      if (matchIndex == -1) {
        spans.add(TextSpan(text: source.substring(start), style: style));
        break;
      }

      if (matchIndex > start) {
        spans.add(
          TextSpan(text: source.substring(start, matchIndex), style: style),
        );
      }

      final matchEnd = matchIndex + normalizedQuery.length;
      spans.add(
        TextSpan(
          text: source.substring(matchIndex, matchEnd),
          style: style.copyWith(
            color: theme.colors.primary,
            decoration: .underline,
            decorationColor: theme.colors.primary,
            decorationThickness: 2,
            fontWeight: .w600,
          ),
        ),
      );
      start = matchEnd;
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final normalizedQuery = query.trim().toLowerCase();

    if (normalizedQuery.isEmpty) {
      return Text(text, style: style, maxLines: maxLines, overflow: overflow);
    }

    return Text.rich(
      TextSpan(
        children: _buildSpans(
          theme: theme,
          source: text,
          normalizedQuery: normalizedQuery,
        ),
      ),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
