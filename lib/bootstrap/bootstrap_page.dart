/// Archivo: bootstrap temporal que apunta al formulario de registro.
import 'package:flutter/material.dart';

import '../paginas/formularios/registro_personas_pag.dart';

/// Page: menú inicial de vistas de ejemplo.
class BootstrapWidget extends StatelessWidget {
  const BootstrapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const RegistroPersonasPag(); // RegistroPersonasPag (registro_personas_pag.dart)
  }
}
