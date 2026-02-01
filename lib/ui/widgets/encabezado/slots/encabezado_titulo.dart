import 'package:flutter/material.dart';

/// Slot de título para el encabezado.
/// Depende de: Flutter Material (Text).
/// No debe: aplicar navegación o lógica de estado.
class EncabezadoTitulo extends StatelessWidget {
  /// Texto visible del título.
  final String titulo;

  const EncabezadoTitulo({super.key, required this.titulo});

  /// Construye el texto del encabezado.
  /// Depende de: Text.
  /// No debe: decidir estilos globales.
  @override
  Widget build(BuildContext context) {
    return Text(titulo);
  }
}
