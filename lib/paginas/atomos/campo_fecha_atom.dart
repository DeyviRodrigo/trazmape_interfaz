/// Archivo: selector de fecha estilizado para formularios.
import 'package:flutter/material.dart';

/// Átomo: selector de fecha con etiqueta.
class CampoFechaAtom extends StatelessWidget {
  final String etiqueta;
  final TextEditingController controller;
  final DateTime? valor;
  final bool readOnly;
  final ValueChanged<DateTime?> onChanged;

  const CampoFechaAtom({
    super.key,
    required this.etiqueta,
    required this.controller,
    required this.valor,
    required this.onChanged,
    this.readOnly = false,
  });

  Future<void> _seleccionarFecha(BuildContext context) async {
    if (readOnly) {
      return;
    }

    final DateTime hoy = DateTime.now();
    final DateTime inicial = valor ?? DateTime(hoy.year - 20, 1, 1);

    final DateTime? seleccion = await showDatePicker(
      context: context,
      initialDate: inicial,
      firstDate: DateTime(1900, 1, 1),
      lastDate: hoy,
    );

    if (seleccion != null) {
      onChanged(seleccion);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta.toUpperCase(),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          readOnly: true,
          enabled: !readOnly,
          onTap: () => _seleccionarFecha(context),
          decoration: InputDecoration(
            hintText: 'Fecha de nacimiento',
            filled: true,
            fillColor: const Color(0xFF111827),
            suffixIcon: Icon(
              Icons.calendar_today_rounded,
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.colorScheme.outline.withOpacity(0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.colorScheme.outline.withOpacity(0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.colorScheme.primary.withOpacity(0.7),
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}
