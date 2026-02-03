/// Archivo: bootstrap temporal que apunta a la pantalla inicial.
import 'package:flutter/material.dart';

import '../paginas/data/personas/personas_data_pag.dart';

/// Page: menú inicial de vistas de ejemplo.
/// Depende de: PersonasDataPag.
/// No debe: contener lógica de navegación compleja.
class BootstrapWidget extends StatelessWidget {
  /// Constructor: crea el bootstrap base.
  /// Depende de: StatelessWidget.
  /// No debe: manejar estado.
  const BootstrapWidget({super.key});

  /// Build: retorna la pantalla inicial del flujo.
  /// Depende de: PersonasDataPag.
  /// No debe: ejecutar lógica de negocio.
  @override
  Widget build(BuildContext context) {
    return const PersonasDataPag(); // PersonasDataPag (personas_data_pag.dart)
  }
}
