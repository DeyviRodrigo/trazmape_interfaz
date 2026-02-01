import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../widgets/encabezado/encabezado_app.dart'; // si lo renombraste -> encabezado_widget.dart

class SeccionEncabezadoApp {
  final EncabezadoUI encabezado;
  final Widget? drawer;

  const SeccionEncabezadoApp({
    required this.encabezado,
    this.drawer,
  });

  PreferredSizeWidget appBar(BuildContext context) {
    return EncabezadoApp(
      menu: encabezado.menu,
      titulo: encabezado.titulo,
      acciones: encabezado.acciones,
    );
  }

  Widget? drawer(BuildContext context) => drawer;
}
