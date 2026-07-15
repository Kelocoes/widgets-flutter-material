import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'flutter design',
      'app_subtitle': 'material widget explorer',
      'collapse_sidebar': 'collapse sidebar',
      'expand_sidebar': 'expand sidebar',
      'view_docs': 'view documentation sheet',
      'reset_to_defaults': 'reset to defaults',
      'documentation': 'documentation',
      'search_placeholder': 'search widgets...',
      'no_results': 'no widgets found',
      'layout': 'layout',
      'input': 'input',
      'display': 'display',
      'navigation': 'navigation',
      'feedback': 'feedback',
      // Common Property Categories
      'dimensions': 'dimensions',
      'appearance': 'appearance',
      'spacing': 'spacing',
      'alignment & child': 'alignment & child',
      // Common Property Labels
      'width': 'width',
      'height': 'height',
      'color': 'color',
      'border radius': 'border radius',
      'padding': 'padding',
      'alignment': 'alignment',
      'show child text': 'show child text',
      'debug spacing borders': 'debug spacing borders',
      // Common Property Options (e.g. Alignments)
      'top left': 'top left',
      'top center': 'top center',
      'top right': 'top right',
      'center left': 'center left',
      'center': 'center',
      'center right': 'center right',
      'bottom left': 'bottom left',
      'bottom center': 'bottom center',
      'bottom right': 'bottom right',
    },
    'es': {
      'app_title': 'flutter design',
      'app_subtitle': 'explorador de widgets de material',
      'collapse_sidebar': 'contraer barra lateral',
      'expand_sidebar': 'expandir barra lateral',
      'view_docs': 'ver hoja de documentación',
      'reset_to_defaults': 'restablecer valores predeterminados',
      'documentation': 'documentación',
      'search_placeholder': 'buscar componentes...',
      'no_results': 'no se encontraron componentes',
      'layout': 'diseño',
      'input': 'entrada',
      'display': 'visualización',
      'navigation': 'navegación',
      'feedback': 'retroalimentación',
      // Common Property Categories
      'dimensions': 'dimensiones',
      'appearance': 'apariencia',
      'spacing': 'espaciado',
      'alignment & child': 'alineación y elemento hijo',
      // Common Property Labels
      'width': 'ancho',
      'height': 'alto',
      'color': 'color',
      'border radius': 'radio del borde',
      'padding': 'espaciado (padding)',
      'alignment': 'alineación',
      'show child text': 'mostrar texto hijo',
      'debug spacing borders': 'mostrar bordes de depuración',
      // Common Property Options (e.g. Alignments)
      'top left': 'arriba a la izquierda',
      'top center': 'arriba al centro',
      'top right': 'arriba a la derecha',
      'center left': 'centro a la izquierda',
      'center': 'centro',
      'center right': 'centro a la derecha',
      'bottom left': 'abajo a la izquierda',
      'bottom center': 'abajo al centro',
      'bottom right': 'abajo a la derecha',
    }
  };

  String translate(String key, {String? defaultValue}) {
    final cleanKey = key.toLowerCase().trim();
    return _localizedValues[locale.languageCode]?[cleanKey] ??
        defaultValue ??
        _localizedValues['en']?[cleanKey] ??
        key;
  }
}

extension LocalizeString on String {
  String tr(BuildContext context, {String? defaultValue}) {
    return AppLocalizations.of(context).translate(this, defaultValue: defaultValue);
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'es'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(LocalizationsDelegate<AppLocalizations> old) => false;
}
