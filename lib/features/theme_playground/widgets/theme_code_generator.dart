import 'package:flutter/material.dart';
import '../../../../shared/widgets/code_viewer.dart';
import '../bloc/theme_config_state.dart';

class ThemeCodeGenerator extends StatefulWidget {
  final ThemeConfigState state;

  const ThemeCodeGenerator({super.key, required this.state});

  @override
  State<ThemeCodeGenerator> createState() => _ThemeCodeGeneratorState();
}

class _ThemeCodeGeneratorState extends State<ThemeCodeGenerator> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String pCol = 'Color(0xFF${widget.state.primaryColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String sCol = 'Color(0xFF${widget.state.secondaryColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String bgCol = 'Color(0xFF${widget.state.backgroundColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String surfCol = 'Color(0xFF${widget.state.surfaceColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String textP = 'Color(0xFF${widget.state.textPrimaryColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String textS = 'Color(0xFF${widget.state.textSecondaryColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String succ = 'Color(0xFF${widget.state.successColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String warn = 'Color(0xFF${widget.state.warningColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
    final String err = 'Color(0xFF${widget.state.errorColor.toARGB32().toRadixString(16).substring(2).toUpperCase()})';

    final String borderRadius = widget.state.borderRadius.toStringAsFixed(1);
    final String cardMargin = widget.state.cardMargin.toStringAsFixed(1);
    final String fontMethod = _getFontFamilyMethodName();

    final String colorsCode = '''
import 'package:flutter/material.dart';

class AppColors {
  static const primary = $pCol;
  static const secondary = $sCol;

  static const background = $bgCol;
  static const surface = $surfCol;

  static const textPrimary = $textP;
  static const textSecondary = $textS;

  static const success = $succ;
  static const warning = $warn;
  static const error = $err;
}
''';

    final String themeCode = '''
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  /*
  En Dart y Flutter, la signature de un método o propiedad getter como esta: 
  static ThemeData get ${widget.state.isDark ? 'dark' : 'light'} 
  implica lo siguiente:

  1. static:
  Significa que este método pertenece a la clase AppTheme en sí, no a una instancia específica de ella. Puedes acceder a él directamente usando el nombre de la clase sin crear un objeto:
  ThemeData tema = AppTheme.${widget.state.isDark ? 'dark' : 'light'}; 
  2. ThemeData:
  Es el tipo de valor que devuelve este getter. ThemeData es una clase de Flutter que contiene toda la configuración visual de la aplicación (colores, tipografía, espaciado, estilos de widgets, etc.).
  3. get ${widget.state.isDark ? 'dark' : 'light'}:
  Indica que es un getter llamado ${widget.state.isDark ? 'dark' : 'light'}. Un getter es un método especial que se comporta como si fuera una propiedad. Permite acceder a un valor de manera simple (como AppTheme.${widget.state.isDark ? 'dark' : 'light'}) en lugar de llamar a un método con paréntesis (como AppTheme.getLight()).
  El nombre ${widget.state.isDark ? 'dark' : 'light'} sugiere que esta configuración de tema es para el modo ${widget.state.isDark ? 'oscuro' : 'claro'} de la aplicación.

  En resumen: 
  static ThemeData get ${widget.state.isDark ? 'dark' : 'light'} es un método
   */
  static ThemeData get ${widget.state.isDark ? 'dark' : 'light'} {
    final textTheme = GoogleFonts.$fontMethod().apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,

      // Esquema de colores
      colorScheme: ColorScheme.${widget.state.isDark ? 'dark' : 'light'}(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
      ),

      scaffoldBackgroundColor: AppColors.background,

      textTheme: textTheme,

      // Estilo de los campos de texto
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular($borderRadius),
        ),
      ),

      // Estilo de los botones
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular($borderRadius),
          ),
        ),
      ),

      // Estilo de las tarjetas
      cardTheme: CardThemeData(
        margin: const EdgeInsets.all($cardMargin),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular($borderRadius),
        ),
      ),
    );
  }
}
''';

    return Column(
      children: [
        TabBar(
          controller: _tabController,
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Colors.white38,
          indicatorColor: Theme.of(context).colorScheme.primary,
          tabs: const [
            Tab(text: 'app_colors.dart'),
            Tab(text: 'app_theme.dart'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              CodeViewer(code: colorsCode),
              CodeViewer(code: themeCode),
            ],
          ),
        ),
      ],
    );
  }

  String _getFontFamilyMethodName() {
    switch (widget.state.fontFamily.toLowerCase()) {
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
