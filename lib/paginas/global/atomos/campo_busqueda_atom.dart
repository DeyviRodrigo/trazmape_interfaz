/// Archivo: átomo de campo de búsqueda reutilizable.
import 'package:flutter/material.dart';

/// Átomo: input de búsqueda con ícono.
/// Depende de: controlador y callbacks externos.
/// No debe: ejecutar búsquedas ni lógica de negocio.
class CampoBusquedaAtom extends StatelessWidget {
  /// Constructor: recibe controlador, hint y callbacks.
  /// Depende de: datos y callbacks externos.
  /// No debe: manejar estado de búsqueda.
  const CampoBusquedaAtom({
    super.key,
    required this.controller,
    this.hint,
    this.onChanged,
    this.onSubmitted,
  });

  /// Controlador del input.
  final TextEditingController controller;

  /// Placeholder del input.
  final String? hint;

  /// Callback de cambio.
  final ValueChanged<String>? onChanged;

  /// Callback de envío.
  final ValueChanged<String>? onSubmitted;

  /// Build: renderiza el campo de búsqueda.
  /// Depende de: tema activo para estilos.
  /// No debe: ejecutar consultas ni validaciones.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search),
        hintText: hint ?? 'Buscar',
        filled: true,
        fillColor: theme.colorScheme.surface.withOpacity(0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
