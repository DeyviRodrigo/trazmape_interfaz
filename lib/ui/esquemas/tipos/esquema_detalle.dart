import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema para pantallas tipo DETALLE (vista y acciones).
/// Depende de: PlantillaUI y submodelos.
/// No debe: crear Scaffold ni ejecutar operaciones de negocio.
class EsquemaDetalle {
  /// Construye una PlantillaUI con encabezado y pie de procesamiento.
  /// Depende de: EncabezadoUI, ContenidoUI, PieUI.
  /// No debe: persistir cambios ni gestionar navegación.
  static PlantillaUI construir({
    required Widget titulo,
    List<Widget> accionesEncabezado = const [],

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,

    required List<Widget> accionesProcesamiento, // por ejemplo: [Salir]
  }) {
    return PlantillaUI(
      encabezado: EncabezadoUI(
        menu: null, // en detalle puedes decidir si hay menú; por defecto no.
        titulo: titulo,
        acciones: accionesEncabezado,
      ),
      contenido: ContenidoUI(
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: null,
      ),
      pie: PieUI(
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
