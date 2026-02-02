import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema: data con encabezado completo y accesos directos.
class EsquemaData {
  static PlantillaUI construir({
    required Widget menu,
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,
    Widget? accionesFlotantes,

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
        accionesFlotantes: accionesFlotantes,
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: accesosDirectos,
        procesamiento: const [], //No muestra (null)
      ),
    );
  }
}
