import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema para pantallas tipo DATA (tabla + acciones).
/// Depende de: PlantillaUI y sus submodelos.
/// No debe: crear Scaffold ni lógica de navegación.
class EsquemaData {
  /// Construye una PlantillaUI con encabezado completo, contenido y accesos directos.
  /// Depende de: EncabezadoUI, ContenidoUI, PieUI.
  /// No debe: mutar estado global ni consultar servicios.
  static PlantillaUI construir({
    required Widget menu,
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,
    Widget? accionesFlotantes,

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
        accionesFlotantes: accionesFlotantes,
      ),
      pie: PieUI(
        accesosDirectos: accesosDirectos,
        procesamiento: const [],
      ),
    );
  }
}
