import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/pie_widget.dart';

/// Sección: pie de la plantilla.
class SeccionPieWidget {
  final PieUI pie;

  final double barHeight;

  final double bottomInset;

  const SeccionPieWidget({
    required this.pie,
    required this.barHeight,
    required this.bottomInset,
  });

  Widget bar(BuildContext context) {
    return PieWidget( // PieWidget (pie_widget.dart)
      pie: pie,
      barHeight: barHeight,
      bottomInset: bottomInset,
    );
  }
}
