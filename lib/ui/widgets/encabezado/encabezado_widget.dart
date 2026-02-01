import 'package:flutter/material.dart';

/// Encabezado base para la plantilla UI.
/// Depende de: widgets/encabezado/slots/* para los widgets de menú/título/acciones.
/// No debe: manejar navegación ni lógica de negocio.
class EncabezadoWidget extends StatelessWidget implements PreferredSizeWidget {
  /// Sub-sección 1: Menú (izquierda)
  final Widget? menu;

  /// Sub-sección 2: Título (centro)
  final Widget titulo;

  /// Sub-sección 3: Acciones (derecha)
  final List<Widget> acciones;

  const EncabezadoWidget({
    super.key,
    this.menu,
    required this.titulo,
    this.acciones = const [],
  });

  /// Construye el AppBar conforme al EncabezadoUI.
  /// Depende de: Flutter Material (AppBar).
  /// No debe: crear Drawer ni acceder a datos externos.
  @override
  Widget build(BuildContext context) {
    return AppBar(
      // Si menu es null, Flutter pone el hamburguesa automático si hay drawer.
      automaticallyImplyLeading: menu == null,
      leading: menu,
      title: titulo,
      actions: acciones,
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
