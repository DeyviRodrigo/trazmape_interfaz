import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';

/// Widget reutilizable para la sección PIE.
/// Depende de: PieUI (plantilla_ui.dart).
/// No debe: definir lógica de negocio ni navegación.
class PieWidget extends StatelessWidget {
  /// Modelo de pie con accesos directos y procesamiento.
  final PieUI pie;

  /// Altura ya calculada (ENTERA) de la barra (sin bottomInset).
  final double barHeight;

  /// Inset inferior del sistema (gestos, etc.)
  final double bottomInset;

  const PieWidget({
    super.key,
    required this.pie,
    required this.barHeight,
    required this.bottomInset,
  });

  /// Construye el BottomAppBar con la prioridad procesamiento > accesos.
  /// Depende de: Flutter Material (BottomAppBar).
  /// No debe: cambiar el contenido del PieUI.
  @override
  Widget build(BuildContext context) {
    final bool tieneProcesamiento = pie.procesamiento.isNotEmpty;
    final bool tieneAccesos = pie.accesosDirectos.isNotEmpty;

    if (!tieneProcesamiento && !tieneAccesos) {
      return const SizedBox.shrink();
    }

    return BottomAppBar(
      child: SizedBox(
        height: barHeight + bottomInset,
        child: Padding(
          padding: EdgeInsets.only(bottom: bottomInset),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: tieneProcesamiento ? pie.procesamiento : pie.accesosDirectos,
          ),
        ),
      ),
    );
  }
}
