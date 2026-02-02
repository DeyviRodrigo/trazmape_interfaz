/// Archivo: barra inferior con acciones del formulario.
import 'package:flutter/material.dart';

import '../atomos/boton_primario_atom.dart';
import '../atomos/boton_secundario_atom.dart';

/// Molécula: barra inferior con acciones de formulario.
class BarraAccionesPieMol extends StatelessWidget {
  final VoidCallback onCancelar;
  final VoidCallback? onGuardar;
  final bool habilitadoGuardar;

  const BarraAccionesPieMol({
    super.key,
    required this.onCancelar,
    required this.onGuardar,
    required this.habilitadoGuardar,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            child: BotonSecundarioAtom( // BotonSecundarioAtom (boton_secundario_atom.dart)
              texto: 'Cancelar',
              onPressed: onCancelar,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: BotonPrimarioAtom( // BotonPrimarioAtom (boton_primario_atom.dart)
              texto: 'Guardar',
              onPressed: habilitadoGuardar ? onGuardar : null,
            ),
          ),
        ],
      ),
    );
  }
}
