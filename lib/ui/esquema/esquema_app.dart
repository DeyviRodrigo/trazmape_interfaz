import 'package:flutter/material.dart';

import '../esquemas/modelo/plantilla_ui.dart';
import '../secciones/seccion_encabezado.dart';
import '../secciones/seccion_contenido.dart';
import '../secciones/seccion_pie.dart';

/// Scaffold base que ensambla encabezado, contenido y pie.
/// Depende de: PlantillaUI y secciones (Seccion*Widget).
/// No debe: decidir si la UI es data/formulario/detalle/informe.
class EsquemaApp extends StatefulWidget {
  final PlantillaUI plantilla;

  /// El Drawer se pasa ya construido. El esquema NO debe conocer usuario/rol.
  final Widget? drawer;

  const EsquemaApp({
    super.key,
    required this.plantilla,
    this.drawer,
  });

  @override
  State<EsquemaApp> createState() => _EsquemaAppState();
}

class _EsquemaAppState extends State<EsquemaApp> {
  @override
  Widget build(BuildContext context) {
    // ====== 1) Calcular tamaños globales para el pie ======
    final media = MediaQuery.of(context);
    final size = media.size;

    final bool isPortrait = size.height >= size.width;
    final double aspect = size.width == 0 ? 1 : (size.height / size.width);

    const double portraitPercent = 0.05;
    const double landscapePercent = 0.10;

    final double targetByPercent =
    (isPortrait ? size.height * portraitPercent : size.height * landscapePercent);

    const double minPortrait = 58;
    const double maxPortrait = 76;
    const double minLandscape = 60;
    const double maxLandscape = 88;

    double aspectBoost = 0;
    if (aspect < 0.70) {
      aspectBoost = 6;
    } else if (aspect > 1.90) {
      aspectBoost = -4;
    }

    final double minH = isPortrait ? minPortrait : minLandscape;
    final double maxH = isPortrait ? maxPortrait : maxLandscape;

    final double barHeight =
    (targetByPercent + aspectBoost).clamp(minH, maxH).ceilToDouble();

    final double bottomInset = media.padding.bottom;

    // ====== 2) Instanciar secciones desde la PlantillaUI ======
    final encabezado = SeccionEncabezadoWidget(
      encabezado: widget.plantilla.encabezado,
      drawerWidget: widget.drawer,
    );

    final contenido = SeccionContenidoWidget(
      contenido: widget.plantilla.contenido,
    );

    final pie = SeccionPieWidget(
      pie: widget.plantilla.pie,
      barHeight: barHeight,
      bottomInset: bottomInset,
    );

    // ====== 3) Ensamblar Scaffold ======
    return Scaffold(
      appBar: encabezado.appBar(context),
      drawer: encabezado.drawer(context),
      body: contenido.body(context),
      bottomNavigationBar: pie.bar(context),
    );
  }
}
