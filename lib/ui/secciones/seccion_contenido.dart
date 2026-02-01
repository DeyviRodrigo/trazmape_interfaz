import 'package:flutter/material.dart';
import '../esquemas/modelo/plantilla_ui.dart';

class SeccionContenidoApp {
  final ContenidoUI contenido;

  const SeccionContenidoApp({
    required this.contenido,
  });

  Widget body(BuildContext context) {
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
