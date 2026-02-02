/// Archivo: sección de documento de identidad del formulario.
import 'package:flutter/material.dart';

import '../atomos/boton_primario_atom.dart';
import '../atomos/campo_seleccion_atom.dart';
import '../atomos/campo_texto_atom.dart';
import '../atomos/enlace_texto_atom.dart';
import '../atomos/tarjeta_seccion_atom.dart';

/// Molécula: sección de documento de identidad con acciones iniciales.
class SeccionDocIdentidadMol extends StatelessWidget {
  final List<String> paises;
  final List<String> tiposDocumento;
  final String? paisSeleccionado;
  final String? tipoSeleccionado;
  final TextEditingController numeroDocumentoController;
  final bool validando;
  final ValueChanged<String?> onPaisChanged;
  final ValueChanged<String?> onTipoChanged;
  final ValueChanged<String> onNumeroDocumentoChanged;
  final VoidCallback onValidar;
  final VoidCallback onRegistrarManual;

  const SeccionDocIdentidadMol({
    super.key,
    required this.paises,
    required this.tiposDocumento,
    required this.paisSeleccionado,
    required this.tipoSeleccionado,
    required this.numeroDocumentoController,
    required this.validando,
    required this.onPaisChanged,
    required this.onTipoChanged,
    required this.onNumeroDocumentoChanged,
    required this.onValidar,
    required this.onRegistrarManual,
  });

  @override
  Widget build(BuildContext context) {
    return TarjetaSeccionAtom( // TarjetaSeccionAtom (tarjeta_seccion_atom.dart)
      titulo: 'Documento de identidad',
      icono: Icons.badge_rounded,
      child: Column(
        children: [
          CampoSeleccionAtom( // CampoSeleccionAtom (campo_seleccion_atom.dart)
            etiqueta: 'País',
            opciones: paises,
            valor: paisSeleccionado,
            onChanged: onPaisChanged,
          ),
          const SizedBox(height: 16),
          CampoSeleccionAtom( // CampoSeleccionAtom (campo_seleccion_atom.dart)
            etiqueta: 'Tipo de documento',
            opciones: tiposDocumento,
            valor: tipoSeleccionado,
            onChanged: onTipoChanged,
          ),
          const SizedBox(height: 16),
          CampoTextoAtom( // CampoTextoAtom (campo_texto_atom.dart)
            etiqueta: 'Número de documento',
            controller: numeroDocumentoController,
            keyboardType: TextInputType.number,
            onChanged: onNumeroDocumentoChanged,
          ),
          const SizedBox(height: 20),
          BotonPrimarioAtom( // BotonPrimarioAtom (boton_primario_atom.dart)
            texto: validando ? 'Validando...' : 'Validar',
            icono: Icons.verified_user_rounded,
            onPressed: validando ? null : onValidar,
          ),
          const SizedBox(height: 8),
          EnlaceTextoAtom( // EnlaceTextoAtom (enlace_texto_atom.dart)
            texto: 'Registrar manualmente',
            onPressed: validando ? null : onRegistrarManual,
          ),
        ],
      ),
    );
  }
}
