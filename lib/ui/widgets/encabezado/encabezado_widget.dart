import 'package:flutter/material.dart';

class EncabezadoApp extends StatelessWidget implements PreferredSizeWidget {
  /// Sub-sección 1: Menú (izquierda)
  final Widget? menu;

  /// Sub-sección 2: Título (centro)
  final Widget titulo;

  /// Sub-sección 3: Acciones (derecha)
  final List<Widget> acciones;

  const EncabezadoApp({
    super.key,
    this.menu,
    required this.titulo,
    this.acciones = const [],
  });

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
