import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:highlight/highlight.dart' show highlight, Node;
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import '../../app/theme.dart';

class CodeViewer extends StatefulWidget {
  final String code;
  const CodeViewer({super.key, required this.code});

  @override
  State<CodeViewer> createState() => _CodeViewerState();
}

class _CodeViewerState extends State<CodeViewer> {
  bool _copied = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _copyToClipboard() {
    if (_copied) return;
    Clipboard.setData(ClipboardData(text: widget.code));
    setState(() {
      _copied = true;
    });

    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copied = false;
        });
      }
    });
  }

  // Helper method to recursively convert highlight.dart Nodes to TextSpans using monokaiSublimeTheme colors
  List<TextSpan> _convertNodes(List<Node> nodes, Map<String, TextStyle> theme) {
    final List<TextSpan> spans = [];

    void traverse(Node node, List<TextSpan> currentSpans) {
      // Look up style directly using node.className as key from monokaiSublimeTheme map.
      // If className is not found in theme, style resolves to null.
      final style = theme[node.className];

      if (node.value != null) {
        currentSpans.add(
          TextSpan(
            text: node.value,
            style: style,
          ),
        );
      } else if (node.children != null) {
        final List<TextSpan> childrenSpans = [];
        for (final child in node.children!) {
          traverse(child, childrenSpans);
        }
        currentSpans.add(
          TextSpan(
            style: style,
            children: childrenSpans,
          ),
        );
      }
    }

    for (final node in nodes) {
      traverse(node, spans);
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final lines = widget.code.split('\n');

    // Parse code into highlighting nodes using Dart grammar parser
    final highlightResult = highlight.parse(widget.code, language: 'dart');
    final List<TextSpan> highlightedSpans = _convertNodes(highlightResult.nodes ?? [], monokaiSublimeTheme);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Dart', style: Theme.of(context).textTheme.labelMedium),
              IconButton(
                icon: Icon(
                  _copied ? Icons.check : Icons.copy,
                  size: 18,
                  color: _copied ? Colors.green : null,
                ),
                tooltip: _copied ? 'Copied!' : 'Copy Code',
                onPressed: _copyToClipboard,
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFF272822), // Monokai Sublime dark background color
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),
            ),
            // Wrap in SelectionArea to enable browser native mouse highlight selection across the entire text row block
            child: SelectionArea(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gutter layout displaying line numbers, styled clean and pleasant
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1F1C), // Slightly darker gutter shade
                          border: Border(
                            right: BorderSide(color: Colors.white10, width: 1),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(
                            lines.length,
                            (index) => Text(
                              '${index + 1}',
                              style: AppTheme.codeStyle.copyWith(
                                color: Colors.white24, // Subtle line numbers
                                fontSize: 13,
                                height: 1.5, // Matches the height of codeStyle lines exactly!
                              ),
                            ),
                          ),
                        ),
                      ),
                      // SelectableText.rich Syntax Highlighting View Area
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                        child: SelectableText.rich(
                          TextSpan(
                            children: highlightedSpans,
                            style: AppTheme.codeStyle.copyWith(
                              fontSize: 13,
                              height: 1.5, // Matches height of gutter line numbers exactly!
                              color: const Color(0xFFF8F8F2), // Monokai text default fallback color
                            ),
                          ),
                          enableInteractiveSelection: true,
                          // Avoid taking focus immediately on render
                          focusNode: FocusNode(skipTraversal: true, canRequestFocus: false),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
