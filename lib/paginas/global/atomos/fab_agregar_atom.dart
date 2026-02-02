/// Archivo: átomo de FAB para agregar.
import 'package:flutter/material.dart';

/// Átomo: botón flotante de acción "+".
/// Depende de: callback externo.
/// No debe: navegar ni ejecutar lógica interna.
class FabAgregarAtom extends StatelessWidget {
  /// Constructor: recibe callback.
  /// Depende de: callback externo.
  /// No debe: manejar estado propio.
  const FabAgregarAtom({
    super.key,
    required this.onPressed,
  });

  /// Callback del botón.
  final VoidCallback onPressed;

  /// Build: renderiza el FAB de agregar.
  /// Depende de: tema activo para estilo.
  /// No debe: ejecutar acciones fuera del callback.
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: const Icon(Icons.add),
    );
  }
}
