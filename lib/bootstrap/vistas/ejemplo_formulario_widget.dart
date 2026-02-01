import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_formulario.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';

/// Page: ejemplo tipo FORMULARIO usando el esquema base.
class EjemploFormularioWidget extends StatelessWidget {
  const EjemploFormularioWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaFormulario.construir( // EsquemaFormulario (esquema_formulario.dart)
      titulo: const EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
        titulo: 'Ejemplo FORMULARIO',
      ),
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accionesFlotantes: null,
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
          Icon(Icons.info_outline),
          SizedBox(width: 8),
          Text('Formulario de ejemplo'),
        ],
      ),
    );
  }

  /// Organismo: contenido principal (placeholder).
  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Formulario',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// Organismo: acciones de procesamiento.
  static List<Widget> _accionesProcesamiento() {
    return [
      FilledButton(
        onPressed: () {},
        child: const Text('Guardar'),
      ),
      OutlinedButton(
        onPressed: () {},
        child: const Text('Deshacer'),
      ),
    ];
  }
}
