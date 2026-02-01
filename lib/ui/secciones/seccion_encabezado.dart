import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/encabezado/encabezado_widget.dart';

/// Sección que traduce EncabezadoUI a AppBar + Drawer.
/// Depende de: EncabezadoUI y EncabezadoWidget.
/// No debe: decidir contenido de negocio ni generar Scaffold.
class SeccionEncabezadoWidget {
  /// Modelo de encabezado de la PlantillaUI.
  final EncabezadoUI encabezado;

  /// Drawer ya construido (por ejemplo, MenuLateralWidget).
  final Widget? drawerWidget;

  const SeccionEncabezadoWidget({
    required this.encabezado,
    this.drawerWidget,
  });

  /// Construye el AppBar a partir del EncabezadoUI.
  /// Depende de: EncabezadoWidget.
  /// No debe: crear el Drawer ni manejar navegación.
  PreferredSizeWidget appBar(BuildContext context) {
    return EncabezadoWidget(
      menu: encabezado.menu,
      titulo: encabezado.titulo,
      acciones: encabezado.acciones,
    );
  }

  /// Devuelve el Drawer inyectado.
  /// Depende de: el Drawer recibido desde el exterior.
  /// No debe: instanciar el Drawer por cuenta propia.
  Widget? drawer(BuildContext context) => drawerWidget;
}
