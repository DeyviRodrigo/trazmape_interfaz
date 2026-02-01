import 'package:flutter/material.dart';

/// Modelo base que describe qué va en Encabezado / Contenido / Pie.
/// Depende de: Flutter widgets para construir la UI.
/// No debe: conocer módulos, rutas ni lógica de negocio.
class PlantillaUI {
  /// Modelo del encabezado.
  final EncabezadoUI encabezado;

  /// Modelo del contenido.
  final ContenidoUI contenido;

  /// Modelo del pie.
  final PieUI pie;

  const PlantillaUI({
    required this.encabezado,
    required this.contenido,
    required this.pie,
  });
}

/// Encabezado en 3 piezas: menú / título / acciones.
/// Depende de: Flutter widgets y slots del encabezado.
/// No debe: manejar navegación ni lógica de permisos.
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

/// Contenido en 3 subzonas: acciones superiores / principal / flotantes.
/// Depende de: Flutter widgets proporcionados por cada vista.
/// No debe: modificar el layout global ni conocer Scaffold.
class ContenidoUI {
  final Widget? accionesSuperiores; // buscar, filtros, etc.
  final Widget principal; // tabla, formulario, dashboard, etc.
  final Widget? accionesFlotantes; // FAB, speed-dial, etc.

  const ContenidoUI({
    this.accionesSuperiores,
    required this.principal,
    this.accionesFlotantes,
  });
}

/// Pie con botones de accesos directos o procesamiento.
/// Depende de: Flutter widgets entregados por la vista.
/// No debe: decidir reglas de negocio ni navegación.
class PieUI {
  final List<Widget> accesosDirectos;
  final List<Widget> procesamiento;

  const PieUI({
    this.accesosDirectos = const [],
    this.procesamiento = const [],
  });
}
