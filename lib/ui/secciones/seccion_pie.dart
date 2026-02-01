import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/pie_widget.dart';

/// Sección que traduce PieUI a la barra inferior.
/// Depende de: PieUI y PieWidget.
/// No debe: crear acciones de negocio ni gestionar estado.
class SeccionPieWidget {
  /// Modelo de pie de la PlantillaUI.
  final PieUI pie;

  /// Altura ya calculada de la barra.
  final double barHeight;

  /// Inset inferior del sistema.
  final double bottomInset;

  const SeccionPieWidget({
    required this.pie,
    required this.barHeight,
    required this.bottomInset,
  });

  /// Construye la barra inferior respetando la prioridad de procesamiento.
  /// Depende de: PieWidget.
  /// No debe: decidir contenido del pie más allá del modelo PieUI.
  Widget bar(BuildContext context) {
    return PieWidget(
      pie: pie,
      barHeight: barHeight,
      bottomInset: bottomInset,
    );
  }
}
