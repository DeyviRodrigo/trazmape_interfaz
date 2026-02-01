import 'package:flutter/material.dart';

import '../encabezado_widget.dart';
import '../slots/encabezado_acciones.dart';
import '../slots/encabezado_menu.dart';
import '../slots/encabezado_titulo.dart';

/// Utilidad: constructor del encabezado con slots.
class ConstructorEncabezado {
  final String titulo;

  final List<Widget> accionesWidgets;

  final Widget? menuOverride;

  const ConstructorEncabezado({
    required this.titulo,
    this.accionesWidgets = const [],
    this.menuOverride,
  });

  PreferredSizeWidget construir(BuildContext context) {
    final Widget menu = menuOverride ??
        Builder(
          builder: (ctx) => EncabezadoMenu( // EncabezadoMenu (encabezado_menu.dart)
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        );

    return EncabezadoWidget( // EncabezadoWidget (encabezado_widget.dart)
      menu: menu,
      titulo: EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
        titulo: titulo,
      ),
      acciones: EncabezadoAcciones.construir( // EncabezadoAcciones (encabezado_acciones.dart)
        accionesWidgets,
      ),
    );
  }
}
