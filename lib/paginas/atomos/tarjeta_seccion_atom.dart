/// Archivo: tarjeta base para secciones de formulario.
import 'package:flutter/material.dart';

/// Átomo: tarjeta base para secciones con título e ícono.
class TarjetaSeccionAtom extends StatelessWidget {
  final String titulo;
  final IconData? icono;
  final Widget child;

  const TarjetaSeccionAtom({
    super.key,
    required this.titulo,
    this.icono,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color fondo = const Color(0xFF141D2B);
    final Color borde = theme.colorScheme.outline.withOpacity(0.4);

    return Container(
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borde),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icono != null)
                Icon(
                  icono,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
              if (icono != null) const SizedBox(width: 8),
              Text(
                titulo.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
