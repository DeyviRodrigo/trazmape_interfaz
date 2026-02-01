import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_formulario.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo FORMULARIO.
/// Depende de: EsquemaFormulario, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploFormularioWidget extends StatelessWidget {
  const EjemploFormularioWidget({super.key});

  /// Construye una PlantillaUI tipo FORMULARIO con contenido placeholder.
  /// Depende de: EsquemaFormulario y widgets base de Flutter.
  /// No debe: ejecutar validaciones ni persistir datos.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaFormulario.construir(
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo FORMULARIO'),
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accionesFlotantes: null,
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
          Icon(Icons.info_outline),
          SizedBox(width: 8),
          Text('Formulario de ejemplo'),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Formulario',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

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
