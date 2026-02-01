import 'package:flutter/material.dart';

/// Modelo base: estructura de la plantilla UI.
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

/// Modelo: encabezado de la plantilla.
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

/// Modelo: contenido de la plantilla.
class ContenidoUI {
  final Widget? accionesSuperiores;
  final Widget principal;
  final Widget? accionesFlotantes;

  const ContenidoUI({
    this.accionesSuperiores,
    required this.principal,
    this.accionesFlotantes,
  });
}

/// Modelo: pie de la plantilla.
class PieUI {
  final List<Widget> accesosDirectos;
  final List<Widget> procesamiento;

  const PieUI({
    this.accesosDirectos = const [],
    this.procesamiento = const [],
  });
}
