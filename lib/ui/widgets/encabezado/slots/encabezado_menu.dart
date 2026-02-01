import 'package:flutter/material.dart';

class EncabezadoMenu extends StatelessWidget {
  final VoidCallback? onPressed;

  const EncabezadoMenu({super.key, this.onPressed});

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
