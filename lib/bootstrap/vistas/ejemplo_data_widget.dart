import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_data.dart';
import '../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo DATA.
/// Depende de: EsquemaData, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploDataWidget extends StatelessWidget {
  const EjemploDataWidget({super.key});

  /// Construye una PlantillaUI tipo DATA con contenido placeholder.
  /// Depende de: EsquemaData y widgets base de Flutter.
  /// No debe: ejecutar lógica de negocio real.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaData.construir(
      menu: Builder(
        builder: (ctx) => EncabezadoMenu(
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo DATA'),
      accionesEncabezado: [
        IconButton(
          tooltip: 'Refrescar',
          icon: const Icon(Icons.refresh),
          onPressed: () {},
        ),
      ],
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accionesFlotantes: _accionesFlotantes(),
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
        children: [
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar (demo)',
              ),
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.filter_list),
            label: const Text('Filtro'),
          ),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return Center(
      child: Text(
        'Tabla',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  static Widget _accionesFlotantes() {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 16),
        child: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  static List<Widget> _accesosDirectos() {
    return [
      TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.download),
        label: const Text('Exportar'),
      ),
      TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.share_outlined),
        label: const Text('Compartir'),
      ),
    ];
  }
}
