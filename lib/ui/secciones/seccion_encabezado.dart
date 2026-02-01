import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/encabezado/encabezado_widget.dart';

/// Sección: encabezado principal de la plantilla.
class SeccionEncabezadoWidget {
  final EncabezadoUI encabezado;

  final Widget? drawerWidget;

  const SeccionEncabezadoWidget({
    required this.encabezado,
    this.drawerWidget,
  });

  PreferredSizeWidget appBar(BuildContext context) {
    return EncabezadoWidget( // EncabezadoWidget (encabezado_widget.dart)
      menu: encabezado.menu,
      titulo: encabezado.titulo,
      acciones: encabezado.acciones,
    );
  }

  Widget? drawer(BuildContext context) => drawerWidget;
}
