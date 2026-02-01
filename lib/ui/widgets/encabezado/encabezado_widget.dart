import 'package:flutter/material.dart';

/// Organismo: encabezado base de la plantilla.
class EncabezadoWidget extends StatelessWidget implements PreferredSizeWidget {
  final Widget? menu;

  final Widget titulo;

  final List<Widget> acciones;

  const EncabezadoWidget({
    super.key,
    this.menu,
    required this.titulo,
    this.acciones = const [],
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
