/// Archivo: sección de información personal del formulario.
import 'package:flutter/material.dart';

import '../atomos/campo_fecha_atom.dart';
import '../atomos/campo_seleccion_atom.dart';
import '../atomos/campo_texto_atom.dart';
import '../atomos/tarjeta_seccion_atom.dart';

/// Molécula: sección de información personal con campos editables.
class SeccionInfoPersonalMol extends StatelessWidget {
  final TextEditingController nombresController;
  final TextEditingController apellidoPaternoController;
  final TextEditingController apellidoMaternoController;
  final TextEditingController fechaNacimientoController;
  final TextEditingController codigoVerificacionController;
  final List<String> generos;
  final String? generoSeleccionado;
  final DateTime? fechaNacimiento;
  final bool readOnlyNombres;
  final bool readOnlyApellidoPaterno;
  final bool readOnlyApellidoMaterno;
  final bool readOnlyFechaNacimiento;
  final bool readOnlyGenero;
  final bool readOnlyCodigoVerificacion;
  final ValueChanged<String> onNombresChanged;
  final ValueChanged<String> onApellidoPaternoChanged;
  final ValueChanged<String> onApellidoMaternoChanged;
  final ValueChanged<String> onCodigoVerificacionChanged;
  final ValueChanged<String?> onGeneroChanged;
  final ValueChanged<DateTime?> onFechaChanged;

  const SeccionInfoPersonalMol({
    super.key,
    required this.nombresController,
    required this.apellidoPaternoController,
    required this.apellidoMaternoController,
    required this.fechaNacimientoController,
    required this.codigoVerificacionController,
    required this.generos,
    required this.generoSeleccionado,
    required this.fechaNacimiento,
    required this.readOnlyNombres,
    required this.readOnlyApellidoPaterno,
    required this.readOnlyApellidoMaterno,
    required this.readOnlyFechaNacimiento,
    required this.readOnlyGenero,
    required this.readOnlyCodigoVerificacion,
    required this.onNombresChanged,
    required this.onApellidoPaternoChanged,
    required this.onApellidoMaternoChanged,
    required this.onCodigoVerificacionChanged,
    required this.onGeneroChanged,
    required this.onFechaChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TarjetaSeccionAtom( // TarjetaSeccionAtom (tarjeta_seccion_atom.dart)
      titulo: 'Información personal',
      icono: Icons.person_outline_rounded,
      child: Column(
        children: [
          CampoTextoAtom( // CampoTextoAtom (campo_texto_atom.dart)
            etiqueta: 'Nombres',
            controller: nombresController,
            readOnly: readOnlyNombres,
            onChanged: onNombresChanged,
          ),
          const SizedBox(height: 16),
          CampoTextoAtom( // CampoTextoAtom (campo_texto_atom.dart)
            etiqueta: 'Apellido paterno',
            controller: apellidoPaternoController,
            readOnly: readOnlyApellidoPaterno,
            onChanged: onApellidoPaternoChanged,
          ),
          const SizedBox(height: 16),
          CampoTextoAtom( // CampoTextoAtom (campo_texto_atom.dart)
            etiqueta: 'Apellido materno',
            controller: apellidoMaternoController,
            readOnly: readOnlyApellidoMaterno,
            onChanged: onApellidoMaternoChanged,
          ),
          const SizedBox(height: 16),
          CampoFechaAtom( // CampoFechaAtom (campo_fecha_atom.dart)
            etiqueta: 'Fecha de nacimiento',
            controller: fechaNacimientoController,
            valor: fechaNacimiento,
            readOnly: readOnlyFechaNacimiento,
            onChanged: onFechaChanged,
          ),
          const SizedBox(height: 16),
          CampoSeleccionAtom( // CampoSeleccionAtom (campo_seleccion_atom.dart)
            etiqueta: 'Género',
            opciones: generos,
            valor: generoSeleccionado,
            onChanged: readOnlyGenero ? null : onGeneroChanged,
          ),
          const SizedBox(height: 16),
          CampoTextoAtom( // CampoTextoAtom (campo_texto_atom.dart)
            etiqueta: 'Código de verificación',
            controller: codigoVerificacionController,
            readOnly: readOnlyCodigoVerificacion,
            keyboardType: TextInputType.number,
            onChanged: onCodigoVerificacionChanged,
          ),
        ],
      ),
    );
  }
}
