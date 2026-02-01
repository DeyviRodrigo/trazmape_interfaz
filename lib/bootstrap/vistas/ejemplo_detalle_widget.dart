import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_detalle.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo DETALLE.
/// Depende de: EsquemaDetalle, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploDetalleWidget extends StatelessWidget {
  const EjemploDetalleWidget({super.key});

  /// Construye una PlantillaUI tipo DETALLE con contenido placeholder.
  /// Depende de: EsquemaDetalle y widgets base de Flutter.
  /// No debe: ejecutar operaciones de negocio reales.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaDetalle.construir(
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo DETALLE'),
      accionesEncabezado: [
        IconButton(
          tooltip: 'Editar',
          icon: const Icon(Icons.edit_outlined),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Eliminar',
          icon: const Icon(Icons.delete_outline),
          onPressed: () {},
        ),
      ],
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accionesProcesamiento: _accionesProcesamiento(),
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
          Icon(Icons.lock_outline),
          SizedBox(width: 8),
          Text('Vista solo lectura'),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Detalle',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  static List<Widget> _accionesProcesamiento() {
    return [
      OutlinedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.exit_to_app),
        label: const Text('Salir'),
      ),
    ];
  }
}
