import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../../core/localization/app_localizations.dart';

/// A documentation side-drawer that renders markdown content.
///
/// If [documentation] starts with `assets/`, the content is loaded from the
/// asset bundle asynchronously; otherwise the string is treated as raw markdown.
class DocsDrawer extends StatelessWidget {
  final String documentation;

  const DocsDrawer({super.key, required this.documentation});

  @override
  Widget build(BuildContext context) {
    final markdownStyle =
        MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
      p: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
    );

    final originalPath = documentation;
    final isSpanish = Localizations.localeOf(context).languageCode == 'es';
    
    final enPath = originalPath.startsWith('assets/docs/') &&
            !originalPath.startsWith('assets/docs/en/') &&
            !originalPath.startsWith('assets/docs/es/')
        ? originalPath.replaceFirst('assets/docs/', 'assets/docs/en/')
        : originalPath;

    final esPath = originalPath.startsWith('assets/docs/') &&
            !originalPath.startsWith('assets/docs/en/') &&
            !originalPath.startsWith('assets/docs/es/')
        ? originalPath.replaceFirst('assets/docs/', 'assets/docs/es/')
        : originalPath.startsWith('assets/docs/en/')
            ? originalPath.replaceFirst('assets/docs/en/', 'assets/docs/es/')
            : originalPath;

    final targetPath = isSpanish ? esPath : enPath;
    final fallbackPath = isSpanish ? enPath : esPath;
    final bundle = DefaultAssetBundle.of(context);

    return Drawer(
      width: 600,
      child: Container(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppBar(
              title: Text('Documentation'.tr(context)),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const Divider(height: 1),
            Expanded(
              child: documentation.startsWith('assets/')
                  ? FutureBuilder<String>(
                      future: bundle
                          .loadString(targetPath)
                          .catchError((error) {
                            return bundle.loadString(fallbackPath);
                          }),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              'Error loading documentation: ${snapshot.error}',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          );
                        }
                        return Markdown(
                          data: snapshot.data ?? '',
                          styleSheet: markdownStyle,
                        );
                      },
                    )
                  : Markdown(
                      data: documentation,
                      styleSheet: markdownStyle,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
