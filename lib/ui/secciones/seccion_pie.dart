import 'package:flutter/material.dart';
import '../esquemas/modelo/plantilla_ui.dart';

class SeccionPieApp {
  final PieUI pie;
  final double barHeight;
  final double bottomInset;

  const SeccionPieApp({
    required this.pie,
    required this.barHeight,
    required this.bottomInset,
  });

  Widget bar(BuildContext context) {
    // Regla: procesamiento gana (formulario/detalle)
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
