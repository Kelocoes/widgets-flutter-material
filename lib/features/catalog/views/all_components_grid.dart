import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../../../core/localization/app_localizations.dart';

class AllComponentsGrid extends StatelessWidget {
  final List<WidgetEntry> entries;
  const AllComponentsGrid({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    // Group entries by category
    final Map<WidgetCategory, List<WidgetEntry>> grouped = {};
    for (var cat in WidgetCategory.values) {
      grouped[cat] = entries.where((e) => e.category == cat).toList();
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0F0E13),
      body: ListView(
        padding: const EdgeInsets.all(32),
        children: WidgetCategory.values.map((category) {
          final catEntries = grouped[category] ?? [];
          if (catEntries.isEmpty) return const SizedBox.shrink();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Header
              Row(
                children: [
                  Icon(category.icon, color: Theme.of(context).colorScheme.primary, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    category.label.tr(context),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 20,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Category Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  mainAxisExtent: 200,
                ),
                itemCount: catEntries.length,
                itemBuilder: (context, index) {
                  return ComponentGridCard(entry: catEntries[index]);
                },
              ),
              const SizedBox(height: 40),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class ComponentGridCard extends StatefulWidget {
  final WidgetEntry entry;
  const ComponentGridCard({super.key, required this.entry});

  @override
  State<ComponentGridCard> createState() => _ComponentGridCardState();
}

class _ComponentGridCardState extends State<ComponentGridCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entry = widget.entry;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        transform: _isHovered
            ? Matrix4.translationValues(0, -6, 0)
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: _isHovered ? const Color(0xFF1B1A20) : const Color(0xFF131217),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? theme.colorScheme.primary : Colors.white.withAlpha(12),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? theme.colorScheme.primary.withAlpha(40)
                  : Colors.black.withAlpha(60),
              blurRadius: _isHovered ? 16 : 8,
              offset: _isHovered ? const Offset(0, 8) : const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => context.go('/widget/${entry.routeName}'),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Icon & Name
                Row(
                  children: [
                    Icon(
                      entry.icon,
                      size: 18,
                      color: _isHovered ? theme.colorScheme.primary : Colors.white54,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        entry.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Illustration (SVG or Fallback Icon)
                Expanded(
                  child: Center(
                    child: SafeSvgWidget(
                      assetPath: 'assets/vectors/${entry.routeName}.svg',
                      fallback: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          entry.icon,
                          size: 32,
                          color: Colors.white.withAlpha(20),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Subtitle: Localized Description
                Text(
                  'desc_${entry.routeName}'.tr(context, defaultValue: entry.description),
                  style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 11,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SafeSvgWidget extends StatelessWidget {
  final String assetPath;
  final Widget fallback;

  const SafeSvgWidget({super.key, required this.assetPath, required this.fallback});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: DefaultAssetBundle.of(context).loadString(assetPath),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return SvgPicture.string(
            snapshot.data!,
            width: 120,
            height: 80,
            fit: BoxFit.contain,
          );
        }
        return fallback;
      },
    );
  }
}
