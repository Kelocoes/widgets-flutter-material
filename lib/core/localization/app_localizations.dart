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
      'app_title': 'Flutter Design',
      'app_subtitle': 'Material Widget Explorer',
      'collapse sidebar': 'Collapse Sidebar',
      'expand sidebar': 'Expand Sidebar',
      'view documentation sheet': 'View Documentation Sheet',
      'change language': 'Change Language',
      'reset to defaults': 'Reset to Defaults',
      'documentation': 'Documentation',
      'all components': 'All Components',
      'explore components': 'Explore Components',
      'components': 'Components',
      'categories': 'Categories',
      'widgets_tab': 'Widgets',
      'theme_tab': 'Theme',
      'layout_tab': 'Layout',
      'sandbox_tab': 'Sandbox',
      'theme playground': 'Theme Playground',
      'layout builder': 'Layout Builder',
      'live sandbox': 'Live Sandbox',
      'roadmap feature': 'Roadmap Feature',
      'conceptual preview': 'Conceptual Preview',
      'color & brightness': 'Color & Brightness',
      'spacing & shape': 'Spacing & Shape',
      'theme options': 'Theme Options',
      'theme explorer': 'Theme Explorer',
      'visualizer & builder': 'Visualizer & Builder',
      'theme_playground_desc': 'A theme generator workspace where you can select seed colors and typography configurations to customize your UI theme and see all widgets rebuild dynamically.',
      'layout_builder_desc': 'A conceptual nesting canvas to drag-and-drop hierarchy structures like Container, Padding, and Text, generating combined layouts and complete custom Dart code.',
      'live_sandbox_desc': 'An interactive live sandbox environment allowing you to write raw Flutter code directly in the browser and see rendering results compiled instantly.',
      'search widgets...': 'Search widgets...',
      'no widgets found': 'No widgets found',
      'properties': 'Properties',
      'generated code': 'Generated Code',
      'layout': 'Layout',
      'input': 'Input',
      'display': 'Display',
      'navigation': 'Navigation',
      'feedback': 'Feedback',
      'dimensions': 'Dimensions',
      'appearance': 'Appearance',
      'spacing': 'Spacing',
      'alignment & child': 'Alignment & Child',
      'width': 'Width',
      'height': 'Height',
      'color': 'Color',
      'border radius': 'Border Radius',
      'padding': 'Padding',
      'alignment': 'Alignment',
      'show child text': 'Show Child Text',
      'debug spacing borders': 'Debug Spacing Borders',
      'top left': 'Top Left',
      'top center': 'Top Center',
      'top right': 'Top Right',
      'center left': 'Center Left',
      'center': 'Center',
      'center right': 'Center Right',
      'bottom left': 'Bottom Left',
      'bottom center': 'Bottom Center',
      'bottom right': 'Bottom Right',
    },
    'es': {
      'app_title': 'Flutter Design',
      'app_subtitle': 'Explorador de Widgets de Material',
      'collapse sidebar': 'Contraer barra lateral',
      'expand sidebar': 'Expandir barra lateral',
      'view documentation sheet': 'Ver hoja de documentación',
      'change language': 'Cambiar idioma',
      'reset to defaults': 'Restablecer valores predeterminados',
      'documentation': 'Documentación',
      'all components': 'Todos los Componentes',
      'explore components': 'Explorar Componentes',
      'components': 'Componentes',
      'categories': 'Categorías',
      'widgets_tab': 'Widgets',
      'theme_tab': 'Tema',
      'layout_tab': 'Diseño',
      'sandbox_tab': 'Pruebas',
      'theme playground': 'Explorador de Temas',
      'layout builder': 'Constructor de Composiciones',
      'live sandbox': 'Editor Interactivo',
      'roadmap feature': 'Funcionalidad de Hoja de Ruta',
      'conceptual preview': 'Vista Previa Conceptual',
      'color & brightness': 'Color y Brillo',
      'spacing & shape': 'Espaciado y Silueta',
      'theme options': 'Opciones de Tema',
      'theme explorer': 'Explorador de Temas',
      'visualizer & builder': 'Visualizador y Creador',
      'theme_playground_desc': 'Un espacio de trabajo para la generación de temas donde puedes elegir colores semilla y configuraciones tipográficas para personalizar tu interfaz y ver cómo todos los widgets se reconstruyen dinámicamente.',
      'layout_builder_desc': 'Un lienzo de anidamiento conceptual para arrastrar y soltar estructuras jerárquicas como Container, Padding y Text, generando layouts combinados y código Dart personalizado completo.',
      'live_sandbox_desc': 'Un entorno interactivo de sandbox en vivo que te permite escribir código Flutter directamente en el navegador y ver los resultados del renderizado compilados al instante.',
      'search widgets...': 'Buscar componentes...',
      'no widgets found': 'No se encontraron componentes',
      'properties': 'Propiedades',
      'generated code': 'Código Generado',
      'layout': 'Diseño',
      'input': 'Entrada',
      'display': 'Visualización',
      'navigation': 'Navegación',
      'feedback': 'Retroalimentación',
      'dimensions': 'Dimensiones',
      'appearance': 'Apariencia',
      'spacing': 'Espaciado',
      'alignment & child': 'Alineación y elemento hijo',
      'width': 'Ancho',
      'height': 'Alto',
      'color': 'Color',
      'border radius': 'Radio del borde',
      'padding': 'Espaciado (Padding)',
      'alignment': 'Alineación',
      'show child text': 'Mostrar texto hijo',
      'debug spacing borders': 'Mostrar bordes de depuración',
      'top left': 'Arriba a la izquierda',
      'top center': 'Arriba al centro',
      'top right': 'Arriba a la derecha',
      'center left': 'Centro a la izquierda',
      'center': 'Centro',
      'center right': 'Centro a la derecha',
      'bottom left': 'Abajo a la izquierda',
      'bottom center': 'Abajo al centro',
      'bottom right': 'Abajo a la derecha',
      'desc_container': 'Un widget de conveniencia que combina pintura, posicionamiento y dimensionamiento comunes.',
      'desc_padding': 'Un widget que añade espaciado interno a su elemento hijo.',
      'desc_row': 'Un widget que organiza a sus elementos hijos en una fila horizontal.',
      'desc_column': 'Un widget que organiza a sus elementos hijos en una columna vertical.',
      'desc_stack': 'Un widget de diseño que posiciona a sus elementos hijos superpuestos uno sobre otro.',
      'desc_grid-view': 'Una cuadrícula desplazable que muestra elementos en una disposición bidimensional.',
      'desc_wrap': 'Un widget que organiza a sus elementos hijos en múltiples líneas horizontales o verticales.',
      'desc_sized-box': 'Una caja con un tamaño específico establecido.',
      'desc_expanded': 'Un widget que expande a un hijo dentro de un Row, Column o Flex.',
      'desc_list-view': 'Una lista desplazable y lineal de widgets.',
      'desc_animated-list': 'Un contenedor desplazable que anima la inserción y eliminación de elementos.',
      'desc_checkbox': 'Un control de diseño Material que permite alternar una configuración o seleccionar múltiples elementos.',
      'desc_button': 'Opciones de botones de diseño Material (Elevated, Outlined, Text).',
      'desc_switch': 'Un control de selección de diseño Material para activar o desactivar un ajuste.',
      'desc_slider': 'Un control de diseño Material para seleccionar un único valor dentro de un rango.',
      'desc_text-field': 'Un campo de texto de diseño Material para la entrada de texto por parte del usuario.',
      'desc_floating-action-button': 'Un botón de acción flotante (FAB) que representa la acción principal de una pantalla.',
      'desc_segmented-button': 'Un botón segmentado que permite seleccionar un valor de un conjunto pequeño de opciones.',
      'desc_dropdown-button': 'Un botón de diseño Material para seleccionar un elemento de una lista desplegable.',
      'desc_radio': 'Un botón de opción de diseño Material para elegir una única opción de un conjunto.',
      'desc_date-picker': 'Un diálogo selector de fecha de diseño Material o widget de calendario integrado.',
      'desc_search-bar': 'Una barra de búsqueda de diseño Material para escribir consultas y ver sugerencias.',
      'desc_time-picker': 'Un diálogo selector de hora de diseño Material.',
      'desc_icon-button': 'Un botón con icono de diseño Material.',
      'desc_range-slider': 'Un control deslizante de diseño Material para seleccionar un rango de valores.',
      'desc_checkbox-list-tile': 'Una fila ListTile que incluye una casilla de verificación (Checkbox).',
      'desc_form': 'Un contenedor para agrupar y validar múltiples campos de entrada de formulario.',
      'desc_text': 'Una secuencia de texto con un único estilo visual.',
      'desc_icon': 'Un widget auxiliar para mostrar iconos gráficos.',
      'desc_card': 'Una tarjeta de diseño Material con esquinas redondeadas y sombra de elevación.',
      'desc_image': 'Un widget que muestra una imagen, con soporte para redimensionamiento, ajuste y alineación.',
      'desc_list-tile': 'Una fila de altura fija que contiene texto y opcionalmente iconos al inicio o al final.',
      'desc_chip': 'Un elemento compacto de diseño Material que representa un atributo, texto o acción.',
      'desc_badge': 'Un widget de insignia para decorar un elemento hijo con un estado, contador o texto.',
      'desc_circle-avatar': 'Un contenedor circular para una imagen o texto, usado para avatares de perfil.',
      'desc_data-table': 'Una tabla de datos de diseño Material para mostrar información en filas y columnas.',
      'desc_expansion-tile': 'Un ListTile de una sola línea que se expande o colapsa para mostrar u ocultar elementos hijos.',
      'desc_divider': 'Una línea delgada horizontal para separar contenido con espaciado en sus lados.',
      'desc_selectable-text': 'Una secuencia de texto que permite al usuario seleccionarlo y copiarlo.',
      'desc_table': 'Un widget que utiliza el algoritmo de diseño de tablas.',
      'desc_animated-container': 'Una versión del widget Container que anima sus transiciones de propiedades.',
      'desc_clip': 'Un widget contenedor que demuestra el recorte con ClipRRect y ClipOval.',
      'desc_box-decoration': 'Una descripción inmutable de cómo pintar o decorar una caja.',
      'desc_drawer': 'Un panel de diseño Material que se desliza horizontalmente desde el borde de un Scaffold.',
      'desc_navigation-bar': 'Una barra de navegación inferior de diseño Material para cambiar de destino rápidamente.',
      'desc_navigation-rail': 'Un riel de navegación lateral de diseño Material para pantallas más anchas.',
      'desc_tab-bar': 'Una barra de pestañas de diseño Material.',
      'desc_app-bar': 'Una barra de aplicación de diseño Material que muestra títulos y acciones.',
      'desc_popup-menu-button': 'Muestra un menú desplegable al presionarlo y notifica la opción seleccionada.',
      'desc_bottom-app-bar': 'Una barra de aplicación inferior de diseño Material que puede alojar acciones y un FAB.',
      'desc_navigation-drawer': 'Un panel de navegación lateral estructurado al estilo Material Design.',
      'desc_snack-bar': 'Un mensaje temporal que se muestra brevemente en la parte inferior de la pantalla.',
      'desc_alert-dialog': 'Un diálogo que alerta al usuario con un mensaje urgente y botones de acción.',
      'desc_tooltip': 'Una etiqueta informativa que aparece al colocar el cursor, mantener presionado o pulsar.',
      'desc_circular-progress-indicator': 'Un indicador de progreso circular de diseño Material para mostrar que la aplicación está ocupada.',
      'desc_linear-progress-indicator': 'Un indicador de progreso lineal de diseño Material (barra de progreso).',
      'desc_bottom-sheet': 'Un panel inferior de diseño Material que se desliza hacia arriba desde la base de la pantalla.',
      'desc_stepper': 'Un widget de diseño Material para guiar al usuario a través de una secuencia de pasos.',
      'desc_simple-dialog': 'Un diálogo simple de diseño Material para seleccionar entre varias opciones.',
      'desc_refresh-indicator': 'Un widget de diseño Material que añade soporte para la interacción de "deslizar para actualizar".',
      'desc_draggable': 'Un widget que puede ser arrastrado y desplazado por el usuario en la pantalla.',
      'desc_future-builder': 'Un widget que se construye a sí mismo a partir de la última respuesta de una tarea asíncrona (Future).',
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
