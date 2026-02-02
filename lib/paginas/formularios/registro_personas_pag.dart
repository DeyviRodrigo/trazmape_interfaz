/// Archivo: página principal del formulario Registro de personas.
import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/modelo/plantilla_ui.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../moleculas/barra_acciones_pie_mol.dart';
import '../organismos/registro_personas_org.dart';

/// Página: pantalla principal del formulario Registro de personas.
class RegistroPersonasPag extends StatefulWidget {
  const RegistroPersonasPag({super.key});

  @override
  State<RegistroPersonasPag> createState() => _RegistroPersonasPagState();
}

class _RegistroPersonasPagState extends State<RegistroPersonasPag> {
  RegistroPersonasBarraEstado _barraEstado = RegistroPersonasBarraEstado(
    mostrar: false,
    habilitarGuardar: false,
    onCancelar: () {},
    onGuardar: () {},
  );

  void _actualizarBarra(RegistroPersonasBarraEstado estado) {
    setState(() {
      _barraEstado = estado;
    });
  }

  @override
  Widget build(BuildContext context) {
    final plantilla = PlantillaUI( // PlantillaUI (plantilla_ui.dart)
      encabezado: EncabezadoUI( // EncabezadoUI (plantilla_ui.dart)
        menu: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        titulo: const EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
          titulo: 'Registro de persona',
        ),
        acciones: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () {},
          ),
        ],
      ),
      contenido: ContenidoUI( // ContenidoUI (plantilla_ui.dart)
        accionesSuperiores: null,
        principal: RegistroPersonasOrg( // RegistroPersonasOrg (registro_personas_org.dart)
          onBarraEstadoChanged: _actualizarBarra,
        ),
        accionesFlotantes: null,
      ),
      pie: PieUI( // PieUI (plantilla_ui.dart)
        accesosDirectos: const [],
        procesamiento: _barraEstado.mostrar
            ? [
                BarraAccionesPieMol( // BarraAccionesPieMol (barra_acciones_pie_mol.dart)
                  onCancelar: _barraEstado.onCancelar,
                  onGuardar: _barraEstado.onGuardar,
                  habilitadoGuardar: _barraEstado.habilitarGuardar,
                ),
              ]
            : const [],
      ),
    );

    return EsquemaApp( // EsquemaApp (esquema_app.dart)
      plantilla: plantilla,
      drawer: null,
    );
  }
}
