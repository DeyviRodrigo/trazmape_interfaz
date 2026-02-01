import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';

/// Organismo: contenido principal de la plantilla.
class ContenidoWidget extends StatelessWidget {
  final ContenidoUI contenido;

  const ContenidoWidget({
    super.key,
    required this.contenido,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children: [
              if (contenido.accionesSuperiores != null)
                contenido.accionesSuperiores!,
              Expanded(child: contenido.principal),
            ],
          ),
          if (contenido.accionesFlotantes != null)
            contenido.accionesFlotantes!,
        ],
      ),
    );
  }
}
