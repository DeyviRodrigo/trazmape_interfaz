/// Archivo: organismo de estado para DATA personas.
import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/dtos/persona_fila_data_dto.dart';
import '../../../../core/servicios/personas_data_srv.dart';
import '../../../formularios/registro_personas_pag.dart';
import '../moleculas/acciones_superiores_personas_data_mol.dart';
import '../moleculas/contenedor_fabs_mol.dart';
import '../moleculas/tabla_personas_data_mol.dart';
import '../../../global/atomos/fab_agregar_atom.dart';

/// Organismo: controla estado, carga y búsqueda del listado.
/// Depende de: PersonasDataSrv, PersonaFilaDataDto y widgets UI.
/// No debe: ejecutar lógica de negocio fuera del listado.
class PersonasDataOrg extends StatefulWidget {
  /// Constructor: recibe builder para inyectar slots.
  /// Depende de: builder con estado del organismo.
  /// No debe: definir UI fija.
  const PersonasDataOrg({
    super.key,
    required this.builder,
  });

  /// Builder: recibe el estado del organismo.
  final Widget Function(BuildContext context, PersonasDataOrgState estado)
      builder;

  /// State: crea instancia del estado del organismo.
  /// Depende de: PersonasDataOrgState.
  /// No debe: contener lógica de UI.
  @override
  PersonasDataOrgState createState() => PersonasDataOrgState();
}

/// Estado: maneja carga, búsqueda y navegación.
/// Depende de: PersonasDataSrv y RegistroPersonasPag.
/// No debe: renderizar fuera de los slots indicados.
class PersonasDataOrgState extends State<PersonasDataOrg> {
  final PersonasDataSrv _servicio = PersonasDataSrv();
  final TextEditingController _busquedaController = TextEditingController();
  Timer? _debounce;

  List<PersonaFilaDataDto> _filas = [];
  bool _cargando = false;
  String? _error;

  /// Init: dispara carga inicial.
  /// Depende de: _cargarListado().
  /// No debe: ejecutar lógica de UI.
  @override
  void initState() {
    super.initState();
    _cargarListado();
  }

  /// Dispose: libera recursos locales.
  /// Depende de: controlador y debounce locales.
  /// No debe: ejecutar llamadas remotas.
  @override
  void dispose() {
    _debounce?.cancel();
    _busquedaController.dispose();
    super.dispose();
  }

  /// Slot: construye acciones superiores.
  /// Depende de: AccionesSuperioresPersonasDataMol.
  /// No debe: ejecutar consultas directas.
  Widget accionesSuperiores(BuildContext context) {
    return AccionesSuperioresPersonasDataMol( // AccionesSuperioresPersonasDataMol (acciones_superiores_personas_data_mol.dart)
      controllerBusqueda: _busquedaController,
      onBusquedaChanged: _onBusquedaChanged,
      onBusquedaSubmitted: _onBusquedaSubmitted,
      onFiltrosPressed: () => _mostrarFiltros(context),
    );
  }

  /// Slot: construye contenido principal.
  /// Depende de: TablaPersonasDataMol.
  /// No debe: ejecutar lógica de negocio.
  Widget contenidoPrincipal(BuildContext context) {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return _widgetError(context);
    }
    if (_filas.isEmpty) {
      return const Center(child: Text('Sin registros'));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TablaPersonasDataMol( // TablaPersonasDataMol (tabla_personas_data_mol.dart)
          filas: _filas,
        ),
      ],
    );
  }

  /// Slot: construye acciones flotantes.
  /// Depende de: ContenedorFabsMol y FabAgregarAtom.
  /// No debe: ejecutar navegación fuera del callback.
  Widget accionesFlotantes(BuildContext context) {
    return ContenedorFabsMol( // ContenedorFabsMol (contenedor_fabs_mol.dart)
      fabs: [
        FabAgregarAtom( // FabAgregarAtom (fab_agregar_atom.dart)
          onPressed: () => _abrirFormulario(context),
        ),
      ],
    );
  }

  /// UI: muestra modal de filtros placeholder.
  /// Depende de: modal inferior del framework.
  /// No debe: aplicar filtros reales.
  void _mostrarFiltros(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'Próximamente',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              Text('Los filtros estarán disponibles en una próxima versión.'),
            ],
          ),
        );
      },
    );
  }

  /// Acción: abre formulario y refresca al volver.
  /// Depende de: navegación y RegistroPersonasPag.
  /// No debe: manipular datos del formulario.
  Future<void> _abrirFormulario(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const RegistroPersonasPag(), // RegistroPersonasPag (registro_personas_pag.dart)
      ),
    );
    await _cargarListado();
  }

  /// Evento: captura cambios en búsqueda.
  /// Depende de: debounce local.
  /// No debe: ejecutar consultas sin debounce.
  void _onBusquedaChanged(String valor) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _aplicarBusqueda(valor);
    });
  }

  /// Evento: aplica búsqueda al enviar.
  /// Depende de: _aplicarBusqueda().
  /// No debe: ejecutar navegación.
  void _onBusquedaSubmitted(String valor) {
    _debounce?.cancel();
    _aplicarBusqueda(valor);
  }

  /// Acción: actualiza query y recarga listado.
  /// Depende de: _cargarListado().
  /// No debe: modificar UI directamente.
  void _aplicarBusqueda(String valor) {
    _busquedaController.value = _busquedaController.value.copyWith(
      text: valor,
      selection: TextSelection.collapsed(offset: valor.length),
    );
    _cargarListado(query: valor);
  }

  /// Acción: carga listado desde servicio.
  /// Depende de: PersonasDataSrv.listar().
  /// No debe: ejecutar selects directos.
  Future<void> _cargarListado({String? query}) async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      final filas = await _servicio.listar( // PersonasDataSrv (personas_data_srv.dart)
        query: query ?? _busquedaController.text,
        limit: 50,
        offset: 0,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _filas = filas;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = 'Ocurrió un error al cargar las personas.';
      });
    } finally {
      if (!mounted) {
        return;
      }
      setState(() {
        _cargando = false;
      });
    }
  }

  /// UI: estado de error con reintento.
  /// Depende de: _cargarListado().
  /// No debe: ocultar errores sin mensaje.
  Widget _widgetError(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_error ?? 'Error al cargar'),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _cargarListado,
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  /// Build: delega en el builder externo.
  /// Depende de: widget.builder.
  /// No debe: ensamblar PlantillaUI directamente.
  @override
  Widget build(BuildContext context) {
    return widget.builder(context, this);
  }
}
