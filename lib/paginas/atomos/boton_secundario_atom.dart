/// Archivo: botón secundario estilizado.
import 'package:flutter/material.dart';

/// Átomo: botón secundario para acciones alternativas.
class BotonSecundarioAtom extends StatelessWidget {
  final String texto;
  final VoidCallback? onPressed;

  const BotonSecundarioAtom({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(texto),
      ),
    );
  }
}
