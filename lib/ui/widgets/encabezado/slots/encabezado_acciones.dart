import 'package:flutter/material.dart';

/// Constructor de la lista de acciones del encabezado.
/// Depende de: widgets proporcionados por el caller.
/// No debe: transformar datos de negocio ni gestionar estado.
class EncabezadoAcciones {
  /// Devuelve la lista de acciones para AppBar.
  /// Depende de: la lista de widgets recibida.
  /// No debe: filtrar acciones por permisos (eso es externo).
  static List<Widget> construir(List<Widget> widgets) => widgets;
}
