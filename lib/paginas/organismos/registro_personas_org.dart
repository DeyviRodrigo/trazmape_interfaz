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
  final List<String> _paises = ['Perú'];
  final List<String> _tiposDocumento = ['DNI', 'CE'];
  final List<String> _generos = ['Masculino', 'Femenino', 'Otro'];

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
    _paisSeleccionado = _paises.first;
    _tipoDocumentoSeleccionado = _tiposDocumento.first;
    _emitirBarraEstado();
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

  Future<void> _validarDocumento() async {
    final String numero = _numeroDocumentoController.text.trim();

    if (numero.isEmpty) {
      _mostrarMensaje('Ingrese número de documento para validar.');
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

      _actualizarEstado(() {
        _validando = false;
        _mostrarInfoPersonal = true;
        _modoManual = false;
        _dniValidado = true;
        _aplicarRespuesta(respuesta);
      });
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

  void _aplicarRespuesta(dynamic respuesta) {
    _estadoBanner = null;
    _mensajeBanner = null;
    _fechaVerificacionOk = null;

    final respuestaMap = _extraerMapa(respuesta);
    if (respuestaMap == null) {
      _estadoBanner = BannerVerificacionEstado.error;
      _mensajeBanner = 'Respuesta inválida del servicio.';
      _mostrarInfoPersonal = false;
      _dniValidado = false;
      return;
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
      _generoSeleccionado = personaMap['genero'] as String?;
      _fechaNacimiento = _parseFecha(personaMap['fecha_nacimiento']);
      _fechaNacimientoController.text =
          _fechaNacimiento != null ? _formatearFecha(_fechaNacimiento!) : '';
    } else {
      _estadoBanner = BannerVerificacionEstado.error;
      _mensajeBanner = 'No se recibieron datos de persona.';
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

    final fechaVerificacionRaw = fuente['ultima_verificacion_ok'];
    _fechaVerificacionOk = _parseFecha(fechaVerificacionRaw);

    if (_fechaVerificacionOk != null) {
      _estadoBanner = BannerVerificacionEstado.verificado;
      _mensajeBanner =
          'Verificado el: ${_formatearFechaHora(_fechaVerificacionOk!)}';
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
  }

  int? _idPaisEmisor() {
    const ids = {'Perú': 1};
    return ids[_paisSeleccionado];
  }

  int? _idTipoDocumento() {
    const ids = {'DNI': 1, 'CE': 2};
    return ids[_tipoDocumentoSeleccionado];
  }

  Future<void> _guardar() async {
    if (!_puedeGuardar()) {
      _mostrarMensaje('Completa los campos obligatorios.');
      return;
    }

    try {
      final cliente = Supabase.instance.client;
      if (_dniValidado &&
          !_modoManual &&
          _idPersona != null &&
          _idPersona!.isNotEmpty) {
        // TODO: Cuando se integre la API robusta, revisar completitud y bloqueo de edición.
        await cliente.from(_tablaPersonas).update({
          'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
          'genero': _generoSeleccionado,
        }).eq('id_persona', _idPersona);

        _mostrarMensaje('Datos complementarios guardados');
        return;
      }

      if (_modoManual) {
        final int? idPaisEmisor = _idPaisEmisor();
        final int? idTipoDoc = _idTipoDocumento();
        if (idPaisEmisor == null || idTipoDoc == null) {
          _mostrarMensaje('Selecciona país y tipo de documento válidos.');
          return;
        }

        final String numeroDocumento = _numeroDocumentoController.text.trim();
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
            await cliente.from(_tablaPersonas).update({
              'nombres': _nombresController.text.trim(),
              'apellido_paterno': _apellidoPaternoController.text.trim(),
              'apellido_materno': _apellidoMaternoController.text.trim(),
              'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
              'genero': _generoSeleccionado,
            }).eq('id_persona', _idPersona);
          }

          if (_idPersonaDoc != null) {
            await cliente.from(_tablaPersonaDocumentos).update({
              'verificado': false,
              'fuente_verificacion': 'MANUAL',
              'fecha_verificacion': ahora.toIso8601String(),
            }).eq('id_persona_doc', _idPersonaDoc);
          }
        } else {
          final dynamic personaCreada = await cliente
              .from(_tablaPersonas)
              .insert({
                'nombres': _nombresController.text.trim(),
                'apellido_paterno': _apellidoPaternoController.text.trim(),
                'apellido_materno': _apellidoMaternoController.text.trim(),
                'fecha_nacimiento': _fechaNacimiento?.toIso8601String(),
                'genero': _generoSeleccionado,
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
    _paisSeleccionado = _paises.first;
    _tipoDocumentoSeleccionado = _tiposDocumento.first;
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
            onPaisChanged: (valor) =>
                _actualizarEstado(() => _paisSeleccionado = valor),
            onTipoChanged: (valor) =>
                _actualizarEstado(() => _tipoDocumentoSeleccionado = valor),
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
