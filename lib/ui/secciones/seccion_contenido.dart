import 'package:flutter/material.dart';

import '../widgets/contenido_app.dart';

/// Sección Contenido:
/// - Administra el body (ContenidoApp)
/// - En el futuro, aquí se decidirá qué "pantalla" cargar:
///   formulario X, informe Y, dashboard, etc.
class SeccionContenidoApp {
  final int selectedIndex;
  final double fabBottomGap;

  const SeccionContenidoApp({
    required this.selectedIndex,
    this.fabBottomGap = 12,
  });

  Widget body(BuildContext context) {
    return ContenidoApp(
      selectedIndex: selectedIndex,
      fabBottomGap: fabBottomGap,
    );
  }
}