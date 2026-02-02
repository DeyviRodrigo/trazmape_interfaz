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
        menu: null, //No muestra
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null, //evaluar mostrarlo en un futuro, como en app de control de tiempos
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: const [], // No muestra
        procesamiento: accionesProcesamiento, //Muestra Salir
      ),
    );
  }
}
