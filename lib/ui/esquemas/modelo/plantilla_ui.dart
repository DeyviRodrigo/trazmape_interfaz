import 'package:flutter/material.dart';

/// PlantillaUI: describe QUÉ VA en el Encabezado / Contenido / Pie.
/// No sabe de módulos. Solo define la “estructura”.
class PlantillaUI {
  final EncabezadoUI encabezado;
  final ContenidoUI contenido;
  final PieUI pie;

  const PlantillaUI({
    required this.encabezado,
    required this.contenido,
    required this.pie,
  });
}

/// Encabezado en 3 piezas: menú / título / acciones
class EncabezadoUI {
  final Widget? menu;
  final Widget titulo;
  final List<Widget> acciones;

  const EncabezadoUI({
    this.menu,
    required this.titulo,
    this.acciones = const [],
  });
}

/// Contenido en 3 subzonas: acciones superiores / contenido principal / acciones flotantes
class ContenidoUI {
  final Widget? accionesSuperiores;   // buscar, filtros, etc.
  final Widget principal;             // tabla, formulario, dashboard, etc.
  final Widget? accionesFlotantes;    // FAB, speed-dial, etc.

  const ContenidoUI({
    this.accionesSuperiores,
    required this.principal,
    this.accionesFlotantes,
  });
}

/// Pie siempre son botones, pero de dos “familias”:
/// - accesosDirectos (navegación)
/// - procesamiento (guardar, deshacer, enviar, etc.)
class PieUI {
  final List<Widget> accesosDirectos;
  final List<Widget> procesamiento;

  const PieUI({
    this.accesosDirectos = const [],
    this.procesamiento = const [],
  });
}
