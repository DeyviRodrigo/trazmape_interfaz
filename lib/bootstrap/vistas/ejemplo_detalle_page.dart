import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_detalle.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';

/// Page: ejemplo tipo DETALLE usando el esquema base.
class EjemploDetalleWidget extends StatelessWidget {
  const EjemploDetalleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaDetalle.construir( // EsquemaDetalle (esquema_detalle.dart)
      titulo: const EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
        titulo: 'Ejemplo DETALLE',
      ),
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

    return EsquemaApp( // EsquemaApp (esquema_app.dart)
      plantilla: plantilla,
      drawer: null,
    );
  }

  /// Organismo: acciones superiores (mensaje de contexto).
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

  /// Organismo: contenido principal (placeholder).
  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Detalle',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// Organismo: acciones de procesamiento.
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
