import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

class EsquemaInforme {
  static PlantillaUI construir({
    required Widget menu,
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,

    required List<Widget> accesosDirectos,
  }) {
    return PlantillaUI(
      encabezado: EncabezadoUI(
        menu: menu,
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI(
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null,
      ),
      pie: PieUI(
        accesosDirectos: accesosDirectos,
        procesamiento: const [],
      ),
    );
  }
}
