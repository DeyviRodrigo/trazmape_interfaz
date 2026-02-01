import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema: detalle con pie de procesamiento.
class EsquemaDetalle {
  static PlantillaUI construir({
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,

    required List<Widget> accionesProcesamiento,
  }) {
    return PlantillaUI( // PlantillaUI (plantilla_ui.dart)
      encabezado: EncabezadoUI( // EncabezadoUI (plantilla_ui.dart)
        menu: null,
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null,
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
