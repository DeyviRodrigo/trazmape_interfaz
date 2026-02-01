import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema para pantallas tipo INFORME (dashboard/visualización).
/// Depende de: PlantillaUI y submodelos.
/// No debe: crear Scaffold ni ejecutar lógica de negocio.
class EsquemaInforme {
  /// Construye una PlantillaUI con encabezado completo y accesos directos.
  /// Depende de: EncabezadoUI, ContenidoUI, PieUI.
  /// No debe: consultar datos remotos.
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
