import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema: informe con encabezado completo y accesos directos.
class EsquemaInforme {
  static PlantillaUI construir({
    required Widget menu,
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,

    required List<Widget> accesosDirectos,
  }) {
    return PlantillaUI( // PlantillaUI (plantilla_ui.dart)
      encabezado: EncabezadoUI( // EncabezadoUI (plantilla_ui.dart)
        menu: menu,
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null,
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: accesosDirectos,
        procesamiento: const [],
      ),
    );
  }
}
