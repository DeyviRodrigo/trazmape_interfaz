/// Archivo: molécula de acciones superiores para DATA personas.
import 'package:flutter/material.dart';

import '../../../global/atomos/boton_filtro_atom.dart';
import '../../../global/atomos/campo_busqueda_atom.dart';

/// Molécula: buscador + botón de filtros.
/// Depende de: CampoBusquedaAtom y BotonFiltroAtom.
/// No debe: ejecutar consultas ni lógica de negocio.
class AccionesSuperioresPersonasDataMol extends StatelessWidget {
  /// Constructor: recibe controlador y callbacks.
  /// Depende de: controlador y callbacks externos.
  /// No debe: manejar estado interno.
  const AccionesSuperioresPersonasDataMol({
    super.key,
    required this.controllerBusqueda,
    required this.onBusquedaChanged,
    required this.onBusquedaSubmitted,
    required this.onFiltrosPressed,
  });

  /// Controlador del campo de búsqueda.
  final TextEditingController controllerBusqueda;

  /// Callback al cambiar búsqueda.
  final ValueChanged<String> onBusquedaChanged;

  /// Callback al enviar búsqueda.
  final ValueChanged<String> onBusquedaSubmitted;

  /// Callback al tocar filtros.
  final VoidCallback onFiltrosPressed;

  /// Build: arma barra de búsqueda y botón de filtros.
  /// Depende de: tema activo para colores y espaciado.
  /// No debe: ejecutar navegación ni consultas.
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        children: [
          CampoBusquedaAtom( // CampoBusquedaAtom (campo_busqueda_atom.dart)
            controller: controllerBusqueda,
            hint: 'Buscar por país, documento o nombres',
            onChanged: onBusquedaChanged,
            onSubmitted: onBusquedaSubmitted,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: BotonFiltroAtom( // BotonFiltroAtom (boton_filtro_atom.dart)
                  onPressed: onFiltrosPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
