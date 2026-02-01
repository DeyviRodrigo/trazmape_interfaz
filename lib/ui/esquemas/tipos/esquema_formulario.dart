import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema: formulario con pie de procesamiento.
class EsquemaFormulario {
  static PlantillaUI construir({
    required Widget titulo,

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,
    Widget? accionesFlotantes,

    required List<Widget> accionesProcesamiento,
  }) {
    return PlantillaUI( // PlantillaUI (plantilla_ui.dart)
      encabezado: EncabezadoUI( // EncabezadoUI (plantilla_ui.dart)
        menu: null,
        titulo: titulo,
        acciones: const [],
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: accionesFlotantes,
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
