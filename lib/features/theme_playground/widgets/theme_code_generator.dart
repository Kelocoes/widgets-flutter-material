import 'package:flutter/material.dart';
import '../../../../shared/widgets/code_viewer.dart';
import '../bloc/theme_config_state.dart';

class ThemeCodeGenerator extends StatelessWidget {
  final ThemeConfigState state;

  const ThemeCodeGenerator({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final String hexColor = '0x${state.seedColor.toARGB32().toRadixString(16).toUpperCase()}';
    final String brightness = state.isDark ? 'Brightness.dark' : 'Brightness.light';
    final String borderRadius = state.borderRadius.toStringAsFixed(1);
    final String cardMargin = state.cardMargin.toStringAsFixed(1);

    final String code = '''
ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color($hexColor),
    brightness: $brightness,
  ),
  textTheme: GoogleFonts.${_getFontFamilyMethodName()}(),
  cardTheme: CardTheme(
    margin: const EdgeInsets.all($cardMargin),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular($borderRadius),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular($borderRadius),
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular($borderRadius),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular($borderRadius),
    ),
  ),
)
''';

    return CodeViewer(code: code);
  }

  String _getFontFamilyMethodName() {
    switch (state.fontFamily.toLowerCase()) {
      case 'roboto':
        return 'robotoTextTheme';
      case 'poppins':
        return 'poppinsTextTheme';
      case 'montserrat':
        return 'montserratTextTheme';
      case 'jetbrains mono':
        return 'jetbrainsMonoTextTheme';
      case 'inter':
      default:
        return 'interTextTheme';
    }
  }
}
