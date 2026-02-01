import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

class EsquemaDetalle {
  static PlantillaUI construir({
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,

    required List<Widget> accionesProcesamiento, // por ejemplo: [Salir]
  }) {
    return PlantillaUI(
      encabezado: EncabezadoUI(
        menu: null, // en detalle puedes decidir si hay menú; por defecto no.
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI(
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null,
      ),
      pie: PieUI(
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
