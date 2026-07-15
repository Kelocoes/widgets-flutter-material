import 'package:flutter/material.dart';

class ThreePanelLayout extends StatefulWidget {
  final Widget sidebar;
  final Widget center;
  final Widget? navigationRail;
  final Widget? rightPanel;
  final bool showSidebar;

  const ThreePanelLayout({
    super.key,
    required this.sidebar,
    required this.center,
    this.navigationRail,
    this.rightPanel,
    this.showSidebar = true,
  });

  @override
  State<ThreePanelLayout> createState() => _ThreePanelLayoutState();
}

class _ThreePanelLayoutState extends State<ThreePanelLayout> {
  double? _rightPanelWidth;
  double _dragStartWidth = 0.0;
  double _dragStartGlobalX = 0.0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final minWidth = 300.0;
    final maxWidth = screenWidth / 2.0;

    double currentWidth = _rightPanelWidth ?? (screenWidth * 0.25);
    currentWidth = currentWidth.clamp(minWidth, maxWidth);

    return Row(
      children: [
        if (widget.navigationRail != null) ...[
          widget.navigationRail!,
          const VerticalDivider(width: 1),
        ],
        if (widget.showSidebar) ...[
          SizedBox(
            width: 280,
            child: widget.sidebar,
          ),
          const VerticalDivider(width: 1),
        ],
        Expanded(
          child: widget.center,
        ),
        if (widget.rightPanel != null) ...[
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragStart: (details) {
              _dragStartWidth = currentWidth;
              _dragStartGlobalX = details.globalPosition.dx;
            },
            onHorizontalDragUpdate: (details) {
              final delta = _dragStartGlobalX - details.globalPosition.dx;
              setState(() {
                _rightPanelWidth = (_dragStartWidth + delta).clamp(minWidth, maxWidth);
              });
            },
            child: MouseRegion(
              cursor: SystemMouseCursors.resizeLeftRight,
              child: Container(
                width: 8,
                color: Colors.transparent,
                child: const VerticalDivider(
                  width: 1,
                  thickness: 1,
                ),
              ),
            ),
          ),
          SizedBox(
            width: currentWidth,
            child: widget.rightPanel!,
          ),
        ],
      ],
    );
  }
}
