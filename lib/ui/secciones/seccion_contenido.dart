import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/contenido_widget.dart';

/// Sección que traduce ContenidoUI al body principal.
/// Depende de: ContenidoUI y ContenidoWidget.
/// No debe: crear Scaffold ni manejar navegación.
class SeccionContenidoWidget {
  /// Modelo de contenido de la PlantillaUI.
  final ContenidoUI contenido;

  const SeccionContenidoWidget({
    required this.contenido,
  });

  /// Construye el body usando el ContenidoWidget.
  /// Depende de: ContenidoWidget.
  /// No debe: alterar los widgets entregados por la PlantillaUI.
  Widget body(BuildContext context) {
    return ContenidoWidget(contenido: contenido);
  }
}
