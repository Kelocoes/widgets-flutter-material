import 'package:flutter/material.dart';

class ThreePanelLayout extends StatelessWidget {
  final Widget sidebar;
  final Widget center;
  final Widget? rightPanel;
  final bool showSidebar;

  const ThreePanelLayout({
    super.key,
    required this.sidebar,
    required this.center,
    this.rightPanel,
    this.showSidebar = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showSidebar) ...[
          SizedBox(
            width: 280,
            child: sidebar,
          ),
          const VerticalDivider(width: 1),
        ],
        Expanded(
          flex: 3,
          child: center,
        ),
        if (rightPanel != null) ...[
          const VerticalDivider(width: 1),
          Expanded(
            flex: 1,
            child: rightPanel!,
          ),
        ],
      ],
    );
  }
}
