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
        menu: null, //No muestra, debe salir del formulario
        titulo: titulo,
        acciones: const [],
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: null, //No muestra, solo es formulario
        principal: contenidoPrincipal,
        accionesFlotantes: null, //No muestra, solo es formulario.
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: const [], //No muestra, solo procesamiento.
        procesamiento: accionesProcesamiento, //Deshacer y guardar
      ),
    );
  }
}
