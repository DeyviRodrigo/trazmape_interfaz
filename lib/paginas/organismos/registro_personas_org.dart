/// Archivo: organismo con lógica del formulario Registro de personas.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../moleculas/banner_verificacion_mol.dart';
import '../moleculas/seccion_doc_identidad_mol.dart';
import '../moleculas/seccion_info_personal_mol.dart';

/// Organismo: controla el flujo del formulario Registro de personas.
class RegistroPersonasOrg extends StatefulWidget {
  final ValueChanged<RegistroPersonasBarraEstado> onBarraEstadoChanged;

  const RegistroPersonasOrg({
    super.key,
    required this.onBarraEstadoChanged,
  });

  @override
  State<RegistroPersonasOrg> createState() => _RegistroPersonasOrgState();
}

class _RegistroPersonasOrgState extends State<RegistroPersonasOrg> {
  static const String _tablaPersonas = 'personas';
  static const String _tablaPersonaDocumentos = 'persona_documentos';
  static const Map<String, String> _generoCodigoPorLabel = {
    'Masculino': 'M',
    'Femenino': 'F',
    'Otro': 'X',
    'No especifica': 'NO_ESPECIFICA',
  };
  final List<String> _paises = [];
  final List<String> _tiposDocumento = [];
  final Map<String, String> _paisIdPorNombre = {};
  final Map<String, String> _paisIsoPorNombre = {};
  final Map<String, String> _documentoIdPorEtiqueta = {};
  List<Map<String, dynamic>> _formatosDocumento = [];
  final List<String> _generos = _generoCodigoPorLabel.keys.toList();

  final TextEditingController _numeroDocumentoController =
      TextEditingController();
  final TextEditingController _nombresController = TextEditingController();
  final TextEditingController _apellidoPaternoController =
      TextEditingController();
  final TextEditingController _apellidoMaternoController =
      TextEditingController();
  final TextEditingController _fechaNacimientoController =
      TextEditingController();
  final TextEditingController _codigoVerificacionController =
      TextEditingController();

  String? _paisSeleccionado;
  String? _tipoDocumentoSeleccionado;
  String? _generoSeleccionado;
  DateTime? _fechaNacimiento;

  bool _mostrarInfoPersonal = false;
  bool _modoManual = false;
  bool _validando = false;
  bool _dniValidado = false;

  BannerVerificacionEstado? _estadoBanner;
  String? _mensajeBanner;
  DateTime? _fechaVerificacionOk;
  String? _idPersona;
  String? _idPersonaDoc;

  @override
  void initState() {
    super.initState();
    _emitirBarraEstado();
    _cargarPaises();
  }

  @override
  void dispose() {
    _numeroDocumentoController.dispose();
    _nombresController.dispose();
    _apellidoPaternoController.dispose();
    _apellidoMaternoController.dispose();
    _fechaNacimientoController.dispose();
    _codigoVerificacionController.dispose();
    super.dispose();
  }

  void _emitirBarraEstado() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      widget.onBarraEstadoChanged(
        RegistroPersonasBarraEstado(
          mostrar: _mostrarInfoPersonal,
          habilitarGuardar: _puedeGuardar(),
          onCancelar: _cancelar,
          onGuardar: _guardar,
        ),
      );
    });
  }

  bool _puedeGuardar() {
    return _paisSeleccionado != null &&
        _tipoDocumentoSeleccionado != null &&
        _numeroDocumentoController.text.trim().isNotEmpty &&
        _nombresController.text.trim().isNotEmpty &&
        _apellidoPaternoController.text.trim().isNotEmpty;
  }

  void _actualizarEstado(void Function() accion) {
    setState(() {
      accion();
    });
    _emitirBarraEstado();
  }

  Future<void> _cargarPaises() async {
    try {
      final cliente = Supabase.instance.client;
      final respuesta = await cliente
          .from('paises')
          .select('id_pais,nombre_pais,iso2,activo')
          .eq('activo', true)
          .order('nombre_pais', ascending: true);
      final lista = _extraerLista(respuesta);
      if (lista.isEmpty) {
        return;
      }
      _actualizarEstado(() {
        _paises.clear();
        _paisIdPorNombre.clear();
        _paisIsoPorNombre.clear();
        String? paisDefecto;
        _paises.addAll(lista.map((item) {
          final Map<String, dynamic> pais = item;
          final String nombre = _nombrePais(pais);
          final String idPais = '${pais['id_pais'] ?? ''}'.trim();
          final String iso2 = '${pais['iso2'] ?? ''}'.trim();
          if (nombre.isNotEmpty && idPais.isNotEmpty) {
            _paisIdPorNombre[nombre] = idPais;
          }
          if (nombre.isNotEmpty && iso2.isNotEmpty) {
            _paisIsoPorNombre[nombre] = iso2;
          }
          if (paisDefecto == null &&
              nombre.isNotEmpty &&
              (iso2 == 'PE' || nombre.toLowerCase() == 'perú')) {
            paisDefecto = nombre;
          }
          return nombre;
        }).where((nombre) => nombre.isNotEmpty));
        if (paisDefecto != null) {
          _paisSeleccionado = paisDefecto;
        } else if (_paises.isNotEmpty &&
            (_paisSeleccionado == null ||
                !_paises.contains(_paisSeleccionado))) {
          _paisSeleccionado = _paises.first;
        }
      });
      await _cargarDocumentos();
    } catch (_) {
      _actualizarEstado(() {
        _paisIdPorNombre.clear();
        _paisIsoPorNombre.clear();
        if (_paises.isEmpty) {
          _paises.add('Perú');
          _paisSeleccionado = _paises.first;
        }
      });
      await _cargarDocumentos();
    }
  }

  String _nombrePais(Map<String, dynamic> pais) {
    return '${pais['nombre_pais'] ?? ''}'.trim();
  }

  Future<void> _cargarDocumentos() async {
    try {
      final cliente = Supabase.instance.client;
      final String? idPais = _paisIdPorNombre[_paisSeleccionado ?? ''];
      var consulta = cliente
          .from('documentos_identidad')
          .select('id_doc,codigo,nombre_documento,pais_aplica')
          .eq('activo', true);
      if (idPais != null && idPais.isNotEmpty) {
        consulta = consulta.or(
          'pais_aplica.is.null,pais_aplica.eq.$idPais',
        );
      } else {
        consulta = consulta.or('pais_aplica.is.null');
      }
      final respuesta = await consulta.order('nombre_documento');
      final lista = _extraerLista(respuesta);
      final String? idPaisActual = _paisIdPorNombre[_paisSeleccionado ?? ''];
      final List<dynamic> documentosPais = [];
      final List<dynamic> documentosGlobales = [];
      for (final item in lista) {
        if (item is Map<String, dynamic>) {
          final String? paisAplica = item['pais_aplica']?.toString();
          if (paisAplica != null && paisAplica.isNotEmpty) {
            if (idPaisActual != null && paisAplica == idPaisActual) {
              documentosPais.add(item);
            }
          } else {
            documentosGlobales.add(item);
          }
        }
      }
      documentosPais.sort((a, b) {
        final String nombreA = _etiquetaDocumento(a as Map<String, dynamic>);
        final String nombreB = _etiquetaDocumento(b as Map<String, dynamic>);
        return nombreA.compareTo(nombreB);
      });
      documentosGlobales.sort((a, b) {
        final String nombreA = _etiquetaDocumento(a as Map<String, dynamic>);
        final String nombreB = _etiquetaDocumento(b as Map<String, dynamic>);
        return nombreA.compareTo(nombreB);
      });
      final List<dynamic> documentosOrdenados = [
        ...documentosPais,
        ...documentosGlobales,
      ];
      _actualizarEstado(() {
        _tiposDocumento.clear();
        _documentoIdPorEtiqueta.clear();
        _tiposDocumento.addAll(documentosOrdenados.map((item) {
          final Map<String, dynamic> documento = item;
          final String etiqueta = _etiquetaDocumento(documento);
          final String idDoc = '${documento['id_doc'] ?? ''}'.trim();
          if (etiqueta.isNotEmpty && idDoc.isNotEmpty) {
            _documentoIdPorEtiqueta[etiqueta] = idDoc;
          }
          return etiqueta;
        }).where((etiqueta) => etiqueta.isNotEmpty));
        if (_tiposDocumento.isNotEmpty &&
            (_tipoDocumentoSeleccionado == null ||
                !_tiposDocumento.contains(_tipoDocumentoSeleccionado))) {
          final String? iso2 = _paisIsoPorNombre[_paisSeleccionado ?? ''];
          if (iso2 == 'PE') {
            final String? etiquetaDni = documentosOrdenados
                .whereType<Map<String, dynamic>>()
                .map(_etiquetaDocumento)
                .firstWhere(
                  (etiqueta) => etiqueta.startsWith('DNI'),
                  orElse: () => '',
                );
            if (etiquetaDni != null && etiquetaDni.isNotEmpty) {
              _tipoDocumentoSeleccionado = etiquetaDni;
            } else {
              _tipoDocumentoSeleccionado = _tiposDocumento.first;
            }
          } else {
            _tipoDocumentoSeleccionado = _tiposDocumento.first;
          }
        }
      });
      await _cargarFormatosDocumento(_idDocumentoSeleccionado());
    } catch (_) {
      _actualizarEstado(() {
        if (_tiposDocumento.isEmpty) {
          _tiposDocumento.addAll(['DNI', 'CE']);
          _tipoDocumentoSeleccionado = _tiposDocumento.first;
        }
        _documentoIdPorEtiqueta.clear();
      });
      await _cargarFormatosDocumento(_idDocumentoSeleccionado());
    }
  }

  String _etiquetaDocumento(Map<String, dynamic> documento) {
    final String codigo = '${documento['codigo'] ?? ''}'.trim();
    final String nombre = '${documento['nombre_documento'] ?? ''}'.trim();
    if (codigo.isEmpty) {
      return nombre;
    }
    if (nombre.isEmpty) {
      return codigo;
    }
    return '$codigo - $nombre';
  }

  String? _idDocumentoSeleccionado() {
    return _documentoIdPorEtiqueta[_tipoDocumentoSeleccionado ?? ''];
  }

  Future<void> _cargarFormatosDocumento(String? idDoc) async {
    if (idDoc == null || idDoc.isEmpty) {
      _actualizarEstado(() {
        _formatosDocumento = [];
      });
      return;
    }
    try {
      final cliente = Supabase.instance.client;
      final respuesta = await cliente
          .from('documentos_identidad_formatos')
          .select('regex_validacion,ejemplo,mensaje_error')
          .eq('id_doc', idDoc)
          .eq('activo', true)
          .order('orden', ascending: true);
      final lista = _extraerLista(respuesta);
      _actualizarEstado(() {
        _formatosDocumento = lista
            .whereType<Map<String, dynamic>>()
            .map((formato) => Map<String, dynamic>.from(formato))
            .toList();
      });
    } catch (_) {
      _actualizarEstado(() {
        _formatosDocumento = [];
      });
    }
  }

  bool _validarFormatoDocumento(String numero) {
    if (_formatosDocumento.isEmpty) {
      return true;
    }
    for (final formato in _formatosDocumento) {
      final String regex = '${formato['regex_validacion'] ?? ''}'.trim();
      if (regex.isEmpty) {
        continue;
      }
      try {
        final RegExp expresion = RegExp(regex);
        if (expresion.hasMatch(numero)) {
          return true;
        }
      } catch (_) {
        continue;
      }
    }
    final Map<String, dynamic> formatoBase = _formatosDocumento.first;
    final String mensaje = '${formatoBase['mensaje_error'] ?? ''}'.trim();
    final String ejemplo = '${formatoBase['ejemplo'] ?? ''}'.trim();
    final String mensajeFinal = ejemplo.isNotEmpty
        ? '$mensaje Ejemplo: $ejemplo'
        : mensaje.isNotEmpty
            ? mensaje
            : 'El número de documento no tiene el formato esperado.';
    _mostrarMensaje(mensajeFinal);
    return false;
  }

  Future<void> _validarDocumento() async {
    final String numero = _numeroDocumentoController.text.trim();

    if (numero.isEmpty) {
      _mostrarMensaje('Ingrese número de documento para validar.');
      return;
    }
    if (_tipoDocumentoSeleccionado == null) {
      _mostrarMensaje('Selecciona el tipo de documento.');
      return;
    }
    if (!_validarFormatoDocumento(numero)) {
      return;
    }

    _actualizarEstado(() {
      _validando = true;
      _estadoBanner = BannerVerificacionEstado.validando;
      _mensajeBanner = 'Validando documento...';
      _mostrarInfoPersonal = false;
      _modoManual = false;
      _dniValidado = false;
      _idPersona = null;
      _idPersonaDoc = null;
    });

    try {
      final cliente = Supabase.instance.client;
      final respuesta = await cliente.rpc(
        'DocsIdPeruDNI_consultor',
        params: {'p_dni': numero},
      );

      if (!mounted) {
        return;
      }

      bool tieneDatos = false;
      _actualizarEstado(() {
        _validando = false;
        _mostrarInfoPersonal = true;
        _modoManual = false;
        _dniValidado = true;
        tieneDatos = _aplicarRespuesta(respuesta);
      });
      if (!tieneDatos) {
        await _cargarDatosPersonaDesdeDb(numero);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }
      _actualizarEstado(() {
        _validando = false;
        _estadoBanner = BannerVerificacionEstado.error;
        _mensajeBanner = 'No se pudo validar el documento.';
        _mostrarInfoPersonal = false;
        _dniValidado = false;
      });
    }
  }

  void _registrarManual() {
    _actualizarEstado(() {
      _modoManual = true;
      _mostrarInfoPersonal = true;
      _dniValidado = false;
      _estadoBanner = null;
      _mensajeBanner = null;
      _fechaVerificacionOk = null;
    });
  }

  Map<String, dynamic>? _extraerMapa(dynamic respuesta) {
    if (respuesta is PostgrestResponse) {
      return _extraerMapa(respuesta.data);
    }
    if (respuesta is String) {
      try {
        final dynamic decodificado = jsonDecode(respuesta);
        return _extraerMapa(decodificado);
      } catch (_) {
        return null;
      }
    }
    if (respuesta is Map<String, dynamic>) {
      return respuesta;
    }
    if (respuesta is List && respuesta.isNotEmpty) {
      final primer = respuesta.first;
      if (primer is Map<String, dynamic>) {
        return primer;
      }
    }
    return null;
  }

  List<dynamic> _extraerLista(dynamic respuesta) {
    if (respuesta is PostgrestResponse) {
      return _extraerLista(respuesta.data);
    }
    if (respuesta is String) {
      try {
        final dynamic decodificado = jsonDecode(respuesta);
        return _extraerLista(decodificado);
      } catch (_) {
        return [];
      }
    }
    if (respuesta is List) {
      return respuesta;
    }
    if (respuesta is Map<String, dynamic>) {
      return [respuesta];
    }
    return [];
  }

  bool _aplicarRespuesta(dynamic respuesta) {
    _estadoBanner = null;
    _mensajeBanner = null;
    _fechaVerificacionOk = null;

    final respuestaMap = _extraerMapa(respuesta);
    if (respuestaMap == null) {
      _estadoBanner = BannerVerificacionEstado.error;
      _mensajeBanner = 'Respuesta inválida del servicio.';
      _mostrarInfoPersonal = false;
      _dniValidado = false;
      return false;
    }

    final String? modo = respuestaMap['modo'] as String?;
    final dynamic resultado =
        modo == 'refresh' ? respuestaMap['resultado'] : null;
    final Map<String, dynamic> fuente =
        _extraerMapa(resultado) ?? respuestaMap;

    final persona = fuente['persona'];
    final bool tienePersona = persona is Map<String, dynamic>;
    final documento = fuente['documento'];
    final bool tieneDocumento = documento is Map<String, dynamic>;
    debugPrint(
      'RegistroPersonasOrg: modo=$modo, persona=$tienePersona, documento=$tieneDocumento',
    );

    if (tienePersona) {
      final Map<String, dynamic> personaMap = persona;
      _idPersona = '${personaMap['id_persona'] ?? personaMap['id'] ?? ''}'.trim();
      if (_idPersona != null && _idPersona!.isEmpty) {
        _idPersona = null;
      }
      _nombresController.text = '${personaMap['nombres'] ?? ''}'.trim();
      _apellidoPaternoController.text =
          '${personaMap['apellido_paterno'] ?? ''}'.trim();
      _apellidoMaternoController.text =
          '${personaMap['apellido_materno'] ?? ''}'.trim();
      _generoSeleccionado =
          _labelGeneroDesdeCodigo(personaMap['genero'] as String?);
      _fechaNacimiento = _parseFecha(personaMap['fecha_nacimiento']);
      _fechaNacimientoController.text =
          _fechaNacimiento != null ? _formatearFecha(_fechaNacimiento!) : '';
    }

    if (tieneDocumento) {
      final Map<String, dynamic> documentoMap = documento;
      _idPersonaDoc =
          '${documentoMap['id_persona_doc'] ?? documentoMap['id'] ?? ''}'.trim();
      if (_idPersonaDoc != null && _idPersonaDoc!.isEmpty) {
        _idPersonaDoc = null;
      }
      _codigoVerificacionController.text =
          '${documentoMap['cod_verificacion'] ?? ''}'.trim();
    }

    _idPersona ??= '${fuente['id_persona'] ?? ''}'.trim();
    if (_idPersona != null && _idPersona!.isEmpty) {
      _idPersona = null;
    }
    _idPersonaDoc ??= '${fuente['id_persona_doc'] ?? ''}'.trim();
    if (_idPersonaDoc != null && _idPersonaDoc!.isEmpty) {
      _idPersonaDoc = null;
    }

    final fechaVerificacionRaw = fuente['ultima_verificacion_ok'];
    _fechaVerificacionOk = _parseFecha(fechaVerificacionRaw);

    if (_fechaVerificacionOk != null) {
      _estadoBanner = BannerVerificacionEstado.verificado;
      _mensajeBanner =
          'Verificado el: ${_formatearFechaHora(_fechaVerificacionOk!)}';
    }

    if (!tienePersona && _idPersona == null && _idPersonaDoc == null) {
      _estadoBanner = BannerVerificacionEstado.error;
      _mensajeBanner = 'No se recibieron datos de persona.';
    }

    return tienePersona || tieneDocumento;
  }

  Future<void> _cargarDatosPersonaDesdeDb(String numeroDocumento) async {
    try {
      final cliente = Supabase.instance.client;
      final String? idPaisEmisor = _idPaisEmisor();
      final String? idTipoDoc = _idTipoDocumento();
      if (idPaisEmisor == null || idTipoDoc == null) {
        return;
      }
      final dynamic respuesta = await cliente
          .from(_tablaPersonaDocumentos)
          .select(
            'id_persona_doc,id_persona,cod_verificacion,fecha_verificacion,'
            'personas(nombres,apellido_paterno,apellido_materno,fecha_nacimiento,genero)',
          )
          .eq('id_pais_emisor', idPaisEmisor)
          .eq('id_tipo_doc', idTipoDoc)
          .eq('num_documento', numeroDocumento)
          .maybeSingle();
      if (respuesta == null) {
        _actualizarEstado(() {
          _estadoBanner = BannerVerificacionEstado.error;
          _mensajeBanner = 'No se recibieron datos de persona.';
        });
        return;
      }
      final Map<String, dynamic> documentoMap = respuesta;
      final dynamic persona = documentoMap['personas'];
      if (persona is Map<String, dynamic>) {
        _actualizarEstado(() {
          _idPersona =
              '${documentoMap['id_persona'] ?? persona['id_persona'] ?? ''}'
                  .trim();
          if (_idPersona != null && _idPersona!.isEmpty) {
            _idPersona = null;
          }
          _idPersonaDoc = '${documentoMap['id_persona_doc'] ?? ''}'.trim();
          if (_idPersonaDoc != null && _idPersonaDoc!.isEmpty) {
            _idPersonaDoc = null;
          }
          _nombresController.text = '${persona['nombres'] ?? ''}'.trim();
          _apellidoPaternoController.text =
              '${persona['apellido_paterno'] ?? ''}'.trim();
          _apellidoMaternoController.text =
              '${persona['apellido_materno'] ?? ''}'.trim();
          _generoSeleccionado =
              _labelGeneroDesdeCodigo(persona['genero'] as String?);
          _fechaNacimiento = _parseFecha(persona['fecha_nacimiento']);
          _fechaNacimientoController.text =
              _fechaNacimiento != null ? _formatearFecha(_fechaNacimiento!) : '';
          _codigoVerificacionController.text =
              '${documentoMap['cod_verificacion'] ?? ''}'.trim();
          _fechaVerificacionOk = _parseFecha(documentoMap['fecha_verificacion']);
          if (_fechaVerificacionOk != null) {
            _estadoBanner = BannerVerificacionEstado.verificado;
            _mensajeBanner =
                'Verificado el: ${_formatearFechaHora(_fechaVerificacionOk!)}';
          } else {
            _estadoBanner = null;
            _mensajeBanner = null;
          }
        });
      } else {
        _actualizarEstado(() {
          _estadoBanner = BannerVerificacionEstado.error;
          _mensajeBanner = 'No se recibieron datos de persona.';
        });
      }
    } catch (_) {
      _actualizarEstado(() {
        _estadoBanner = BannerVerificacionEstado.error;
        _mensajeBanner = 'No se pudo cargar la información de la persona.';
      });
    }
  }

  Future<String?> _obtenerIdPersonaPorDocumento(String numeroDocumento) async {
    try {
      final cliente = Supabase.instance.client;
      final String? idPaisEmisor = _idPaisEmisor();
      final String? idTipoDoc = _idTipoDocumento();
      if (idPaisEmisor == null || idTipoDoc == null) {
        return null;
      }
      final dynamic respuesta = await cliente
          .from(_tablaPersonaDocumentos)
          .select('id_persona')
          .eq('id_pais_emisor', idPaisEmisor)
          .eq('id_tipo_doc', idTipoDoc)
          .eq('num_documento', numeroDocumento)
          .maybeSingle();
      if (respuesta == null) {
        return null;
      }
      final Map<String, dynamic> documentoMap = respuesta;
      final String idPersona = '${documentoMap['id_persona'] ?? ''}'.trim();
      return idPersona.isNotEmpty ? idPersona : null;
    } catch (_) {
      return null;
    }
  }

  bool _esSoloFechaGeneroEditable() {
    // TODO: Revisar API de verificación para determinar si los datos son completos.
    // Si la API entrega datos completos verificados, ningún campo debe ser editable.
    // Si la API es incompleta, permitir editar solo campos no verificados (por ahora
    // cumpleaños y género).
    return _dniValidado && !_modoManual;
  }

  bool _esEditableCompleto() => _modoManual;

  DateTime? _parseFecha(dynamic valor) {
    if (valor == null) {
      return null;
    }
    if (valor is DateTime) {
      return valor;
    }
    return DateTime.tryParse(valor.toString());
  }

  String _formatearFecha(DateTime fecha) {
    const meses = [
      'ENE',
      'FEB',
      'MAR',
      'ABR',
      'MAY',
      'JUN',
      'JUL',
      'AGO',
      'SEP',
      'OCT',
      'NOV',
      'DIC',
    ];
    final String mes = meses[fecha.month - 1];
    return '${fecha.day.toString().padLeft(2, '0')} $mes ${fecha.year}';
  }

  String _formatearFechaHora(DateTime fecha) {
    final String fechaBase = _formatearFecha(fecha);
    final String hora =
        '${fecha.hour.toString().padLeft(2, '0')}:${fecha.minute.toString().padLeft(2, '0')}';
    return '$fechaBase, $hora';
  }

  void _cancelar() {
    _actualizarEstado(_limpiarFormulario);
    _cargarDocumentos();
  }

  void _onPaisChanged(String? valor) {
    _actualizarEstado(() {
      _paisSeleccionado = valor;
      _tipoDocumentoSeleccionado = null;
    });
    _cargarDocumentos();
  }

  void _onTipoDocumentoChanged(String? valor) {
    _actualizarEstado(() {
      _tipoDocumentoSeleccionado = valor;
    });
    _cargarFormatosDocumento(_idDocumentoSeleccionado());
  }

  String? _idPaisEmisor() {
    return _paisIdPorNombre[_paisSeleccionado ?? ''];
  }

  String? _idTipoDocumento() {
    return _documentoIdPorEtiqueta[_tipoDocumentoSeleccionado ?? ''];
  }

  /// Convierte código de género a label usando _generoCodigoPorLabel; no consulta BD.
  String? _labelGeneroDesdeCodigo(String? codigo) {
    if (codigo == null || codigo.isEmpty) {
      return null;
    }
    if (_generoCodigoPorLabel.containsKey(codigo)) {
      return codigo;
    }
    for (final entry in _generoCodigoPorLabel.entries) {
      if (entry.value == codigo) {
        return entry.key;
      }
    }
    return null;
  }

  Future<void> _guardar() async {
    if (!_puedeGuardar()) {
      _mostrarMensaje('Completa los campos obligatorios.');
      return;
    }

    final String numeroDocumento = _numeroDocumentoController.text.trim();
    if (_modoManual && !_validarFormatoDocumento(numeroDocumento)) {
      return;
    }

    try {
      final cliente = Supabase.instance.client;
      final String? codigoGenero =
          _generoCodigoPorLabel[_generoSeleccionado ?? ''];
      if (_dniValidado &&
          !_modoManual &&
          _idPersona != null &&
          _idPersona!.isNotEmpty) {
        final String idPersona = _idPersona!;
        // TODO: Cuando se integre la API robusta, revisar completitud y bloqueo de edición.
        await cliente.from(_tablaPersonas).update({
          'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
          'genero': codigoGenero,
        }).eq('id_persona', idPersona);

        _mostrarMensaje('Datos complementarios guardados');
        return;
      }
      if (_dniValidado && !_modoManual) {
        final String? idPersonaFinal =
            _idPersona ?? await _obtenerIdPersonaPorDocumento(numeroDocumento);
        if (idPersonaFinal == null || idPersonaFinal.isEmpty) {
          _mostrarMensaje('No se pudo guardar el registro.');
          return;
        }
        _idPersona = idPersonaFinal;
        // TODO: Cuando se integre la API robusta, revisar completitud y bloqueo de edición.
        await cliente.from(_tablaPersonas).update({
          'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
          'genero': codigoGenero,
        }).eq('id_persona', idPersonaFinal);

        _mostrarMensaje('Datos complementarios guardados');
        return;
      }

      if (_modoManual) {
        final String? idPaisEmisor = _idPaisEmisor();
        final String? idTipoDoc = _idTipoDocumento();
        if (idPaisEmisor == null || idTipoDoc == null) {
          _mostrarMensaje('Selecciona país y tipo de documento válidos.');
          return;
        }

        final dynamic existente = await cliente
            .from(_tablaPersonaDocumentos)
            .select('id_persona_doc,id_persona')
            .eq('id_pais_emisor', idPaisEmisor)
            .eq('id_tipo_doc', idTipoDoc)
            .eq('num_documento', numeroDocumento)
            .maybeSingle();

        final DateTime ahora = DateTime.now();
        if (existente != null) {
          final Map<String, dynamic> existenteMap = existente;
          _idPersonaDoc =
              '${existenteMap['id_persona_doc'] ?? existenteMap['id'] ?? ''}'
                  .trim();
          if (_idPersonaDoc != null && _idPersonaDoc!.isEmpty) {
            _idPersonaDoc = null;
          }
          _idPersona =
              '${existenteMap['id_persona'] ?? existenteMap['id_persona_ref'] ?? ''}'
                  .trim();
          if (_idPersona != null && _idPersona!.isEmpty) {
            _idPersona = null;
          }

          if (_idPersona != null) {
            final String idPersona = _idPersona!;
            await cliente.from(_tablaPersonas).update({
              'nombres': _nombresController.text.trim(),
              'apellido_paterno': _apellidoPaternoController.text.trim(),
              'apellido_materno': _apellidoMaternoController.text.trim(),
              'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
              'genero': codigoGenero,
            }).eq('id_persona', idPersona);
          }

          if (_idPersonaDoc != null) {
            final String idPersonaDoc = _idPersonaDoc!;
            await cliente.from(_tablaPersonaDocumentos).update({
              'verificado': false,
              'fuente_verificacion': 'MANUAL',
              'fecha_verificacion': ahora.toIso8601String(),
            }).eq('id_persona_doc', idPersonaDoc);
          }
        } else {
          final dynamic personaCreada = await cliente
              .from(_tablaPersonas)
              .insert({
                'nombres': _nombresController.text.trim(),
                'apellido_paterno': _apellidoPaternoController.text.trim(),
                'apellido_materno': _apellidoMaternoController.text.trim(),
                'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
                'genero': codigoGenero,
              })
              .select('id_persona')
              .single();
          final Map<String, dynamic> personaMap = personaCreada;
          _idPersona = '${personaMap['id_persona'] ?? personaMap['id'] ?? ''}'
              .trim();
          if (_idPersona != null && _idPersona!.isEmpty) {
            _idPersona = null;
          }

          final dynamic documentoCreado = await cliente
              .from(_tablaPersonaDocumentos)
              .insert({
                'id_persona': _idPersona,
                'id_pais_emisor': idPaisEmisor,
                'id_tipo_doc': idTipoDoc,
                'num_documento': numeroDocumento,
                'verificado': false,
                'fuente_verificacion': 'MANUAL',
                'fecha_verificacion': ahora.toIso8601String(),
              })
              .select('id_persona_doc')
              .single();
          final Map<String, dynamic> documentoMap = documentoCreado;
          _idPersonaDoc =
              '${documentoMap['id_persona_doc'] ?? documentoMap['id'] ?? ''}'
                  .trim();
          if (_idPersonaDoc != null && _idPersonaDoc!.isEmpty) {
            _idPersonaDoc = null;
          }
        }

        _actualizarEstado(() {
          _estadoBanner = BannerVerificacionEstado.manual;
          _mensajeBanner = 'Registrado manualmente';
          _fechaVerificacionOk = null;
          _dniValidado = false;
        });
        _mostrarMensaje('Registro guardado manualmente.');
        return;
      }

      _mostrarMensaje('No se pudo determinar el modo de guardado.');
    } catch (error) {
      _mostrarMensaje('No se pudo guardar el registro.');
    }
  }

  void _limpiarFormulario() {
    _numeroDocumentoController.clear();
    _nombresController.clear();
    _apellidoPaternoController.clear();
    _apellidoMaternoController.clear();
    _fechaNacimientoController.clear();
    _codigoVerificacionController.clear();
    _generoSeleccionado = null;
    _fechaNacimiento = null;
    _mostrarInfoPersonal = false;
    _modoManual = false;
    _validando = false;
    _dniValidado = false;
    _estadoBanner = null;
    _mensajeBanner = null;
    _fechaVerificacionOk = null;
    _idPersona = null;
    _idPersonaDoc = null;
    _paisSeleccionado = _paises.isNotEmpty ? _paises.first : null;
    _tipoDocumentoSeleccionado =
        _tiposDocumento.isNotEmpty ? _tiposDocumento.first : null;
    _formatosDocumento = [];
  }

  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool editableCompleto = _esEditableCompleto();
    final bool soloFechaGenero = _esSoloFechaGeneroEditable();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          SeccionDocIdentidadMol( // SeccionDocIdentidadMol (seccion_doc_identidad_mol.dart)
            paises: _paises,
            tiposDocumento: _tiposDocumento,
            paisSeleccionado: _paisSeleccionado,
            tipoSeleccionado: _tipoDocumentoSeleccionado,
            numeroDocumentoController: _numeroDocumentoController,
            validando: _validando,
            onPaisChanged: _onPaisChanged,
            onTipoChanged: _onTipoDocumentoChanged,
            onNumeroDocumentoChanged: (_) => _actualizarEstado(() {}),
            onValidar: _validarDocumento,
            onRegistrarManual: _registrarManual,
          ),
          if (_estadoBanner != null && _mensajeBanner != null) ...[
            const SizedBox(height: 16),
            BannerVerificacionMol( // BannerVerificacionMol (banner_verificacion_mol.dart)
              estado: _estadoBanner!,
              mensaje: _mensajeBanner!,
            ),
          ],
          if (_mostrarInfoPersonal) ...[
            const SizedBox(height: 20),
            SeccionInfoPersonalMol( // SeccionInfoPersonalMol (seccion_info_personal_mol.dart)
              nombresController: _nombresController,
              apellidoPaternoController: _apellidoPaternoController,
              apellidoMaternoController: _apellidoMaternoController,
              fechaNacimientoController: _fechaNacimientoController,
              codigoVerificacionController: _codigoVerificacionController,
              generos: _generos,
              generoSeleccionado: _generoSeleccionado,
              fechaNacimiento: _fechaNacimiento,
              readOnlyNombres: !(editableCompleto),
              readOnlyApellidoPaterno: !(editableCompleto),
              readOnlyApellidoMaterno: !(editableCompleto),
              readOnlyFechaNacimiento: !(editableCompleto || soloFechaGenero),
              readOnlyGenero: !(editableCompleto || soloFechaGenero),
              readOnlyCodigoVerificacion: !(editableCompleto),
              onNombresChanged: (_) => _actualizarEstado(() {}),
              onApellidoPaternoChanged: (_) => _actualizarEstado(() {}),
              onApellidoMaternoChanged: (_) => _actualizarEstado(() {}),
              onCodigoVerificacionChanged: (_) => _actualizarEstado(() {}),
              onGeneroChanged: (valor) =>
                  _actualizarEstado(() => _generoSeleccionado = valor),
              onFechaChanged: (fecha) => _actualizarEstado(() {
                _fechaNacimiento = fecha;
                _fechaNacimientoController.text =
                    fecha != null ? _formatearFecha(fecha) : '';
              }),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// Modelo: estado de la barra inferior del formulario.
class RegistroPersonasBarraEstado {
  final bool mostrar;
  final bool habilitarGuardar;
  final VoidCallback onCancelar;
  final VoidCallback onGuardar;

  RegistroPersonasBarraEstado({
    required this.mostrar,
    required this.habilitarGuardar,
    required this.onCancelar,
    required this.onGuardar,
  });
}
