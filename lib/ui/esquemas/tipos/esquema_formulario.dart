import 'package:flutter/material.dart';
import '../modelo/plantilla_ui.dart';

/// Esquema para pantallas tipo FORMULARIO (entrada de datos).
/// Depende de: PlantillaUI y submodelos.
/// No debe: crear Scaffold ni manejar persistencia.
class EsquemaFormulario {
  /// Construye una PlantillaUI con encabezado simple y pie de procesamiento.
  /// Depende de: EncabezadoUI, ContenidoUI, PieUI.
  /// No debe: ejecutar validaciones ni guardar datos.
  static PlantillaUI construir({
    required Widget titulo,

    Widget? accionesSuperiores,
    required Widget contenidoPrincipal,
    Widget? accionesFlotantes,

    required List<Widget> accionesProcesamiento,
  }) {
    return PlantillaUI(
      encabezado: EncabezadoUI(
        menu: null,
        titulo: titulo,
        acciones: const [],
      ),
      contenido: ContenidoUI(
        accionesSuperiores: accionesSuperiores,
        principal: contenidoPrincipal,
        accionesFlotantes: accionesFlotantes,
      ),
      pie: PieUI(
        accesosDirectos: const [],
        procesamiento: accionesProcesamiento,
      ),
    );
  }
}
