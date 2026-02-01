import 'package:flutter/material.dart';

import 'vistas/ejemplo_data_widget.dart';
import 'vistas/ejemplo_detalle_widget.dart';
import 'vistas/ejemplo_formulario_widget.dart';
import 'vistas/ejemplo_informe_widget.dart';

/// Page: menú inicial de vistas de ejemplo.
class BootstrapWidget extends StatelessWidget {
  const BootstrapWidget({super.key});

  void abrirPagina(BuildContext context, Widget pagina) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pagina),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <_BootstrapItemData>[
      _BootstrapItemData(
        title: 'Vista ejemplo DATA',
        icon: Icons.table_chart_outlined,
        page: const EjemploDataWidget(), // EjemploDataWidget (ejemplo_data_widget.dart)
      ),
      _BootstrapItemData(
        title: 'Vista ejemplo FORMULARIO',
        icon: Icons.edit_note_outlined,
        page: const EjemploFormularioWidget(), // EjemploFormularioWidget (ejemplo_formulario_widget.dart)
      ),
      _BootstrapItemData(
        title: 'Vista ejemplo DETALLE',
        icon: Icons.info_outline,
        page: const EjemploDetalleWidget(), // EjemploDetalleWidget (ejemplo_detalle_widget.dart)
      ),
      _BootstrapItemData(
        title: 'Vista ejemplo INFORME',
        icon: Icons.insights_outlined,
        page: const EjemploInformeWidget(), // EjemploInformeWidget (ejemplo_informe_widget.dart)
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bootstrap de ejemplos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          return _BootstrapItem(
            title: item.title,
            icon: item.icon,
            onTap: () => abrirPagina(context, item.page),
          );
        },
      ),
    );
  }
}

/// Modelo: item interno del menú.
class _BootstrapItemData {
  final String title;
  final IconData icon;
  final Widget page;

  const _BootstrapItemData({
    required this.title,
    required this.icon,
    required this.page,
  });
}

/// Molécula: tarjeta de navegación del menú.
class _BootstrapItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _BootstrapItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
