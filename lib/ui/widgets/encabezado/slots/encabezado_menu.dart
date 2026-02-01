import 'package:flutter/material.dart';

/// Botón de menú para el encabezado.
/// Depende de: Scaffold.of(context).openDrawer().
/// No debe: manejar navegación compleja ni estado global.
class EncabezadoMenu extends StatelessWidget {
  /// Acción opcional para abrir el Drawer.
  final VoidCallback? onPressed;

  const EncabezadoMenu({super.key, this.onPressed});

  /// Construye el botón de menú.
  /// Depende de: IconButton (Material).
  /// No debe: renderizar contenido adicional.
  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Menú',
      icon: const Icon(Icons.menu),
      onPressed: onPressed ??
              () {
            Scaffold.of(context).openDrawer();
          },
    );
  }
}
