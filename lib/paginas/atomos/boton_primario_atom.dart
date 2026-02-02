/// Archivo: botón primario estilizado.
import 'package:flutter/material.dart';

/// Átomo: botón principal de acción.
class BotonPrimarioAtom extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;
  final IconData? icono;

  const BotonPrimarioAtom({
    super.key,
    required this.texto,
    required this.onPressed,
    this.icono,
  });

  @override
  Widget build(BuildContext context) {
    final Widget label = Text(texto);

    return SizedBox(
      width: double.infinity,
      child: icono == null
          ? ElevatedButton(
              onPressed: onPressed,
              child: label,
            )
          : ElevatedButton.icon(
              onPressed: onPressed,
              icon: Icon(icono),
              label: label,
            ),
    );
  }
}
