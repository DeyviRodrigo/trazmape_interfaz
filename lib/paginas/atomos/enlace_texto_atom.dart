/// Archivo: enlace de texto estilizado.
import 'package:flutter/material.dart';

/// Átomo: enlace de texto para acciones secundarias.
class EnlaceTextoAtom extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;

  const EnlaceTextoAtom({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextButton(
      onPressed: onPressed,
      child: Text(
        texto,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.primary,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
