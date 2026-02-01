import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/contenido_widget.dart';

/// Sección: contenido principal de la plantilla.
class SeccionContenidoWidget {
  final ContenidoUI contenido;

  const SeccionContenidoWidget({
    required this.contenido,
  });

  Widget body(BuildContext context) {
    return ContenidoWidget( // ContenidoWidget (contenido_widget.dart)
      contenido: contenido,
    );
  }
}
