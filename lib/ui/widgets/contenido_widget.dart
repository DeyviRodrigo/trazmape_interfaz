import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';

/// Widget reutilizable para la sección CONTENIDO.
/// Depende de: ContenidoUI (plantilla_ui.dart).
/// No debe: decidir navegación ni lógica de negocio.
class ContenidoWidget extends StatelessWidget {
  /// Modelo de contenido que define las subzonas.
  final ContenidoUI contenido;

  const ContenidoWidget({
    super.key,
    required this.contenido,
  });

  /// Construye el body con acciones superiores, contenido principal y flotantes.
  /// Depende de: Flutter Material (SafeArea, Stack, Column).
  /// No debe: modificar los widgets entregados por ContenidoUI.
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
