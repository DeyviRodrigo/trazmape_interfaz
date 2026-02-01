import 'package:flutter/material.dart';

import '../encabezado_widget.dart';
import '../slots/encabezado_acciones.dart';
import '../slots/encabezado_menu.dart';
import '../slots/encabezado_titulo.dart';

/// Constructor utilitario para armar el encabezado con slots.
/// Depende de: widgets/encabezado/slots/* y EncabezadoWidget.
/// No debe: contener lógica de navegación ni estado de pantalla.
class ConstructorEncabezado {
  /// Texto principal del encabezado.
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

  /// Construye un AppBar basado en los slots del encabezado.
  /// Depende de: EncabezadoMenu, EncabezadoTitulo, EncabezadoAcciones.
  /// No debe: instanciar Scaffold ni modificar estado global.
  PreferredSizeWidget construir(BuildContext context) {
    // Importante: para que el botón menú pueda llamar Scaffold.of(context)
    final Widget menu = menuOverride ??
        Builder(
          builder: (ctx) => EncabezadoMenu(
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        );

    return EncabezadoWidget(
      menu: menu,
      titulo: EncabezadoTitulo(titulo: titulo),
      acciones: EncabezadoAcciones.construir(accionesWidgets),
    );
  }
}
