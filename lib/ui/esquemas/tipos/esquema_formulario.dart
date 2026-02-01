import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

class EsquemaFormulario {
  static PlantillaUI construir({
    required Widget titulo,

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,
    Widget? accionesFlotantes,

    required List<Widget> accionesProcesamiento,
  }) {
    return PlantillaUI(
      encabezado: EncabezadoUI(
        menu: null,
        titulo: titulo,
        acciones: const [],
      ),
      contenido: ContenidoUI(
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: accionesFlotantes,
      ),
      pie: PieUI(
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
