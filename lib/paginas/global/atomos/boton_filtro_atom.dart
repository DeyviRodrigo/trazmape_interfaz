/// Archivo: átomo de botón de filtros.
import 'package:flutter/material.dart';

/// Átomo: botón para abrir filtros.
/// Depende de: callback externo.
/// No debe: abrir modales ni ejecutar lógica.
class BotonFiltroAtom extends StatelessWidget {
  /// Constructor: recibe texto y callback.
  /// Depende de: callback externo.
  /// No debe: manejar estado ni navegación.
  const BotonFiltroAtom({
    super.key,
    this.texto = 'Filtros',
    required this.onPressed,
  });

  /// Texto del botón.
  final String texto;

  /// Callback del botón.
  final VoidCallback onPressed;

  /// Build: renderiza el botón de filtros.
  /// Depende de: tema activo para estilo.
  /// No debe: ejecutar acciones fuera del callback.
  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.filter_list),
      label: Text(texto),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
