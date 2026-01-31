import 'package:flutter/material.dart';

class EncabezadoApp extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const EncabezadoApp({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // ✅ Muestra el ícono hamburguesa cuando el Scaffold tiene drawer
      automaticallyImplyLeading: true,

      // (opcional) estilo
      centerTitle: false,

      title: Text(title),
      actions: actions ??
          [
            IconButton(
              tooltip: 'Notificaciones (prueba)',
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
            IconButton(
              tooltip: 'Ajustes (prueba)',
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
