import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_informe.dart';
import '../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo INFORME.
/// Depende de: EsquemaInforme, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploInformeWidget extends StatelessWidget {
  const EjemploInformeWidget({super.key});

  /// Construye una PlantillaUI tipo INFORME con contenido placeholder.
  /// Depende de: EsquemaInforme y widgets base de Flutter.
  /// No debe: ejecutar reportes reales.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaInforme.construir(
      menu: Builder(
        builder: (ctx) => EncabezadoMenu(
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo INFORME'),
      accionesEncabezado: [
        IconButton(
          tooltip: 'Imprimir',
          icon: const Icon(Icons.print_outlined),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Filtrar',
          icon: const Icon(Icons.filter_alt_outlined),
          onPressed: () {},
        ),
      ],
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accesosDirectos: _accesosDirectos(),
    );

    return EsquemaApp(
      plantilla: plantilla,
      drawer: const MenuLateralWidget(),
    );
  }

  static Widget _accionesSuperiores() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: const [
          Icon(Icons.analytics_outlined),
          SizedBox(width: 8),
          Text('Resumen de indicadores'),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Dashboard',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  static List<Widget> _accesosDirectos() {
    return [
      TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.share_outlined),
        label: const Text('Compartir'),
      ),
      TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.file_download_outlined),
        label: const Text('Descargar'),
      ),
    ];
  }
}
