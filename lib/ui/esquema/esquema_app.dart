import 'package:flutter/material.dart';

import '../secciones/seccion_encabezado.dart';
import '../secciones/seccion_contenido.dart';
import '../secciones/seccion_pie.dart';

class EsquemaApp extends StatefulWidget {
  final String title;

  const EsquemaApp({super.key, required this.title});

  @override
  State<EsquemaApp> createState() => _EsquemaAppState();
}

class _EsquemaAppState extends State<EsquemaApp> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    // ====== 1) Calcular tamaños (barHeight y bottomInset) ======
    final media = MediaQuery.of(context);
    final size = media.size;

    final bool isPortrait = size.height >= size.width;
    final double aspect = size.width == 0 ? 1 : (size.height / size.width);

    // % solicitados
    const double portraitPercent = 0.05;
    const double landscapePercent = 0.10;

    final double targetByPercent =
    (isPortrait ? size.height * portraitPercent : size.height * landscapePercent);

    // Rangos por orientación
    const double minPortrait = 58;
    const double maxPortrait = 76;
    const double minLandscape = 60;
    const double maxLandscape = 88;

    // Ajuste extra por relación alto/largo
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

    // ====== 2) Instanciar secciones (encabezado, contenido, pie) ======
    final encabezado = SeccionEncabezadoApp(
      title: widget.title,
      // Puedes cambiar estos datos luego, por ahora son de prueba.
      userName: 'Carlos Ramirez',
      userRole: 'Administrador de Campo',
    );

    final contenido = SeccionContenidoApp(
      selectedIndex: _selectedIndex,
      fabBottomGap: 16,
    );

    final pie = SeccionPieApp(
      selectedIndex: _selectedIndex,
      onTap: _onItemTapped,
      barHeight: barHeight,
      bottomInset: bottomInset,
    );

    // ====== 3) Ensamblar (Scaffold) ======
    return Scaffold(
      appBar: encabezado.appBar(context),
      drawer: encabezado.drawer(context),
      body: contenido.body(context),
      bottomNavigationBar: pie.bar(context),
    );
  }
}