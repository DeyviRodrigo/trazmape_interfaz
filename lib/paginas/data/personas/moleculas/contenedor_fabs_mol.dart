/// Archivo: molécula contenedora de FABs.
import 'package:flutter/material.dart';

/// Molécula: contenedor de FABs alineados abajo derecha.
/// Depende de: lista de widgets FAB.
/// No debe: ejecutar acciones fuera de callbacks de los FAB.
class ContenedorFabsMol extends StatelessWidget {
  /// Constructor: recibe lista de FABs.
  /// Depende de: widgets ya construidos.
  /// No debe: crear FABs con lógica interna.
  const ContenedorFabsMol({
    super.key,
    required this.fabs,
  });

  /// Lista de FABs.
  final List<Widget> fabs;

  /// Build: posiciona FABs en columna.
  /// Depende de: EdgeInsets para espaciado.
  /// No debe: manejar navegación.
  @override
  Widget build(BuildContext context) {
    if (fabs.isEmpty) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < fabs.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              fabs[i],
            ],
          ],
        ),
      ),
    );
  }
}
