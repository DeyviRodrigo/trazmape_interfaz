import 'package:flutter/material.dart';

import '../widgets/pie_app.dart';

/// Sección Pie:
/// - Administra el bottomNavigationBar (PieApp)
/// - Recibe tamaños calculados desde el Esquema (barHeight + bottomInset)
/// - Recibe selectedIndex y callback para cambios
class SeccionPieApp {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final double barHeight;
  final double bottomInset;

  const SeccionPieApp({
    required this.selectedIndex,
    required this.onTap,
    required this.barHeight,
    required this.bottomInset,
  });

  Widget bar(BuildContext context) {
    return PieApp(
      selectedIndex: selectedIndex,
      onTap: onTap,
      barHeight: barHeight,
      bottomInset: bottomInset,
    );
  }
}
