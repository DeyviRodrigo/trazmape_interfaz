import 'package:flutter/material.dart';

import '../widgets/encabezado_app.dart';
import '../widgets/menu_lateral_app.dart';

/// Sección Encabezado:
/// - Administra el AppBar (EncabezadoApp)
/// - Administra el Drawer (MenuLateralApp)
///
/// Idea (modo simple):
/// Es como un "encargado" que entrega dos piezas:
/// 1) la barra superior
/// 2) el menú lateral
class SeccionEncabezadoApp {
  final String title;

  // Datos del usuario (por ahora fijos / de prueba).
  // En el futuro: vendrán de sesión / BD.
  final String userName;
  final String userRole;

  // Acciones opcionales para el AppBar
  final List<Widget>? actions;

  const SeccionEncabezadoApp({
    required this.title,
    this.userName = 'Carlos Ramirez',
    this.userRole = 'Administrador de Campo',
    this.actions,
  });

  /// Construye el AppBar de esta sección
  PreferredSizeWidget appBar(BuildContext context) {
    return EncabezadoApp(
      title: title,
      actions: actions,
    );
  }

  /// Construye el Drawer de esta sección
  Widget drawer(BuildContext context) {
    return MenuLateralApp(
      userName: userName,
      userRole: userRole,
    );
  }
}
