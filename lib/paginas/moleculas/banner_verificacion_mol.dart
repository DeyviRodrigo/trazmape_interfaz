/// Archivo: banner visual para estados de verificación.
import 'package:flutter/material.dart';

/// Molécula: banner informativo de verificación.
class BannerVerificacionMol extends StatelessWidget {
  final BannerVerificacionEstado estado;
  final String mensaje;

  const BannerVerificacionMol({
    super.key,
    required this.estado,
    required this.mensaje,
  });

  Color _colorFondo(BuildContext context) {
    switch (estado) {
      case BannerVerificacionEstado.validando:
        return const Color(0xFF1E293B);
      case BannerVerificacionEstado.verificado:
        return const Color(0xFF0E3B2E);
      case BannerVerificacionEstado.manual:
        return const Color(0xFF1F2A44);
      case BannerVerificacionEstado.error:
        return const Color(0xFF3B1F1F);
    }
  }

  Color _colorIcono(BuildContext context) {
    switch (estado) {
      case BannerVerificacionEstado.validando:
        return Theme.of(context).colorScheme.primary;
      case BannerVerificacionEstado.verificado:
        return const Color(0xFF31D0AA);
      case BannerVerificacionEstado.manual:
        return const Color(0xFF9BB2FF);
      case BannerVerificacionEstado.error:
        return Theme.of(context).colorScheme.error;
    }
  }

  IconData _icono() {
    switch (estado) {
      case BannerVerificacionEstado.validando:
        return Icons.hourglass_bottom_rounded;
      case BannerVerificacionEstado.verificado:
        return Icons.verified_rounded;
      case BannerVerificacionEstado.manual:
        return Icons.edit_note_rounded;
      case BannerVerificacionEstado.error:
        return Icons.error_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: _colorFondo(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _colorIcono(context).withOpacity(0.4)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(_icono(), color: _colorIcono(context)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              mensaje,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Estado: variantes del banner de verificación.
enum BannerVerificacionEstado {
  validando,
  verificado,
  manual,
  error,
}
