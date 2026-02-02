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
        acciones: accionesEncabezado, //Imprimir, descargar, actualizar
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: accionesSuperiores, //Filtros
        principal: contenidoPrincipal,
        accionesFlotantes: null, //No cuenta
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: accesosDirectos,
        procesamiento: const [], //No muestra, null
      ),
    );
  }
}
