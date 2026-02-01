import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';

/// Organismo: pie de la plantilla.
class PieWidget extends StatelessWidget {
  final PieUI pie;

  final double barHeight;

  final double bottomInset;

  const PieWidget({
    super.key,
    required this.pie,
    required this.barHeight,
    required this.bottomInset,
  });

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
