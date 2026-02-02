/// Archivo: pantalla DATA de personas.
import 'package:flutter/material.dart';

import '../../../ui/esquema/esquema_app.dart';
import '../../../ui/esquemas/tipos/esquema_data.dart';
import '../../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../../ui/widgets/menu_lateral_widget.dart';
import 'organismos/personas_data_org.dart';

/// Página: DATA personas con esquema base.
/// Depende de: EsquemaApp, EsquemaData y PersonasDataOrg.
/// No debe: contener lógica de carga ni consultas.
class PersonasDataPag extends StatelessWidget {
  /// Constructor: pantalla DATA personas.
  /// Depende de: StatelessWidget.
  /// No debe: manejar estado.
  const PersonasDataPag({super.key});

  /// Build: arma plantilla usando slots del organismo.
  /// Depende de: PersonasDataOrg y EsquemaData.
  /// No debe: ejecutar lógica de negocio.
  @override
  Widget build(BuildContext context) {
    return PersonasDataOrg(
      builder: (context, estado) {
        final plantilla = EsquemaData.construir( // EsquemaData (esquema_data.dart)
          menu: Builder(
            builder: (ctx) => EncabezadoMenu( // EncabezadoMenu (encabezado_menu.dart)
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),
          titulo: const EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
            titulo: 'Personas',
          ),
          accionesSuperiores: estado.accionesSuperiores(context),
          contenidoPrincipal: estado.contenidoPrincipal(context),
          accionesFlotantes: estado.accionesFlotantes(context),
          accesosDirectos: const [],
        );

        return EsquemaApp( // EsquemaApp (esquema_app.dart)
          plantilla: plantilla,
          drawer: const MenuLateralWidget(), // MenuLateralWidget (menu_lateral_widget.dart)
        );
      },
    );
  }
}
