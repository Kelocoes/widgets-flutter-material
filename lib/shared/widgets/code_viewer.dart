import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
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

  @override
  Widget build(BuildContext context) {
    // Generate code line strings to render gutters alongside selectable highlighted code blocks
    final lines = widget.code.split('\n');
    final maxLineNumberWidth = lines.length.toString().length * 10.0 + 8.0;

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
            // Wrap in SelectionArea to enable text selection/highlighting for all inner elements
            child: SelectionArea(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gutter layout displaying line numbers
                      Container(
                        width: maxLineNumberWidth,
                        padding: const EdgeInsets.only(top: 16, bottom: 16, left: 8, right: 8),
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1F1C), // Slightly darker gutter shade
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(
                            lines.length,
                            (index) => Text(
                              '${index + 1}',
                              style: AppTheme.codeStyle.copyWith(
                                color: Colors.white30,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Syntax Highlighting View Area
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                        child: HighlightView(
                          widget.code,
                          language: 'dart',
                          theme: monokaiSublimeTheme,
                          textStyle: AppTheme.codeStyle.copyWith(fontSize: 13),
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
