import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';

class ToolPlaceholderPage extends StatelessWidget {
  final int toolIndex;

  const ToolPlaceholderPage({super.key, required this.toolIndex});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Define content based on active index
    String title = '';
    String description = '';
    IconData icon = Icons.help_outline;
    Widget illustration = const SizedBox.shrink();

    switch (toolIndex) {
      case 1: // Theme Playground
        title = 'Theme Playground'.tr(context);
        description = 'theme_playground_desc'.tr(context);
        icon = Icons.palette_outlined;
        illustration = _buildThemeIllustration(context);
        break;
      case 2: // Layout Builder
        title = 'Layout Builder'.tr(context);
        description = 'layout_builder_desc'.tr(context);
        icon = Icons.layers_outlined;
        illustration = _buildLayoutIllustration(context);
        break;
      case 3: // Live Sandbox
        title = 'Live Sandbox'.tr(context);
        description = 'live_sandbox_desc'.tr(context);
        icon = Icons.code_outlined;
        illustration = _buildSandboxIllustration(context);
        break;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0F0E13),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withAlpha(20),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 48, color: theme.colorScheme.primary),
                ),
                const SizedBox(height: 24),

                // Title
                Text(
                  title,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                // Roadmap Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer.withAlpha(50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Roadmap Feature'.tr(context),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Description
                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white60,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),

                // Visual Conceptual Illustration Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16151A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withAlpha(10)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Conceptual Preview'.tr(context),
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: Colors.white38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Center(child: illustration),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Conceptual illustration of color scheme builder
  Widget _buildThemeIllustration(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: [
        _buildColorTile('Primary', theme.colorScheme.primary),
        _buildColorTile('Secondary', theme.colorScheme.secondary),
        _buildColorTile('Tertiary', theme.colorScheme.tertiary),
        _buildColorTile('Outline', theme.colorScheme.outline),
      ],
    );
  }

  Widget _buildColorTile(String name, Color color) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(30),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }

  // Conceptual illustration of nesting layers (tree view)
  Widget _buildLayoutIllustration(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(40),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withAlpha(10)),
      ),
      child: Column(
        children: [
          _buildLayoutNode('Margin (SizedBox)', theme.colorScheme.outline),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: _buildLayoutNode('Container (BoxDecoration)', theme.colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 40),
            child: _buildLayoutNode('Padding', theme.colorScheme.secondary),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 60),
            child: _buildLayoutNode('Text ("Hello World")', theme.colorScheme.tertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildLayoutNode(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(100), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.drag_indicator, size: 16, color: color.withAlpha(150)),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  // Conceptual illustration of live sandbox code editor split view
  Widget _buildSandboxIllustration(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Code mock side
        Expanded(
          child: Container(
            height: 120,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E24),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withAlpha(10)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('1  ElevatedButton(', style: TextStyle(color: Colors.white54, fontFamily: 'monospace', fontSize: 11)),
                Text('2    onPressed: () {},', style: TextStyle(color: Colors.white54, fontFamily: 'monospace', fontSize: 11)),
                Text('3    child: Text("Click"),', style: TextStyle(color: Colors.white54, fontFamily: 'monospace', fontSize: 11)),
                Text('4  )', style: TextStyle(color: Colors.white54, fontFamily: 'monospace', fontSize: 11)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        const Icon(Icons.arrow_forward_rounded, color: Colors.white30),
        const SizedBox(width: 16),
        // Preview mock side
        Expanded(
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withAlpha(10)),
            ),
            child: Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Click'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
