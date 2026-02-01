import 'package:flutter/material.dart';

import '../encabezado_widget.dart';
import '../secciones/encabezado_menu.dart';
import '../secciones/encabezado_titulo.dart';
import '../secciones/encabezado_acciones.dart';

class ConstructorEncabezado {
  final String titulo;

  /// Widgets que quieras mostrar a la derecha (pueden ser acciones o cualquier widget).
  final List<Widget> accionesWidgets;

  /// Si quieres reemplazar el menú por otro widget en el futuro, lo pasas aquí.
  final Widget? menuOverride;

  const ConstructorEncabezado({
    required this.titulo,
    this.accionesWidgets = const [],
    this.menuOverride,
  });

  PreferredSizeWidget construir(BuildContext context) {
    // Importante: para que el botón menú pueda llamar Scaffold.of(context)
    final Widget menu = menuOverride ??
        Builder(
          builder: (ctx) => EncabezadoMenu(
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        );

    return EncabezadoApp(
      menu: menu,
      titulo: EncabezadoTitulo(titulo: titulo),
      acciones: EncabezadoAcciones.construir(accionesWidgets),
    );
  }
}
