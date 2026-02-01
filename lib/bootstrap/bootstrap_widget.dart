import 'package:flutter/material.dart';

import 'vistas/ejemplo_data_widget.dart';
import 'vistas/ejemplo_detalle_widget.dart';
import 'vistas/ejemplo_formulario_widget.dart';
import 'vistas/ejemplo_informe_widget.dart';

/// Navegador inicial que permite acceder a las vistas de ejemplo.
/// Depende de: Navigator.push y las vistas ejemplo.
/// No debe: construir PlantillaUI ni usar EsquemaApp directamente.
class BootstrapWidget extends StatelessWidget {
  const BootstrapWidget({super.key});

  /// Construye el menú con las 4 opciones de ejemplo.
  /// Depende de: Scaffold, ListView, ListTile.
  /// No debe: manejar estado complejo de navegación.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bootstrap de ejemplos'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _BootstrapItem(
            title: 'Vista ejemplo DATA',
            icon: Icons.table_chart_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EjemploDataWidget(),
                ),
              );
            },
          ),
          _BootstrapItem(
            title: 'Vista ejemplo FORMULARIO',
            icon: Icons.edit_note_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EjemploFormularioWidget(),
                ),
              );
            },
          ),
          _BootstrapItem(
            title: 'Vista ejemplo DETALLE',
            icon: Icons.info_outline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EjemploDetalleWidget(),
                ),
              );
            },
          ),
          _BootstrapItem(
            title: 'Vista ejemplo INFORME',
            icon: Icons.insights_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EjemploInformeWidget(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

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
