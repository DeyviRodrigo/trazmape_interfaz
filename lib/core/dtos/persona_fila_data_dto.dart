/// Archivo: DTO para una fila del listado DATA de personas.
class PersonaFilaDataDto {
  /// DTO: representa una fila de persona en el listado DATA.
  /// Depende de: estructura Map<String, dynamic> de la RPC.
  /// No debe: contener lógica de negocio ni validaciones complejas.
  PersonaFilaDataDto({
    required this.idPersona,
    required this.idPersonaDoc,
    required this.pais,
    required this.tipoDocumento,
    required this.numDocumento,
    required this.nombres,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.verificado,
    required this.fechaVerificacion,
  });

  /// Campo: id persona.
  final String idPersona;

  /// Campo: id del documento de persona.
  final String idPersonaDoc;

  /// Campo: nombre de país.
  final String pais;

  /// Campo: código de tipo de documento.
  final String tipoDocumento;

  /// Campo: número de documento.
  final String numDocumento;

  /// Campo: nombres.
  final String nombres;

  /// Campo: apellido paterno.
  final String apellidoPaterno;

  /// Campo: apellido materno.
  final String apellidoMaterno;

  /// Campo: verificado.
  final bool verificado;

  /// Campo: fecha de verificación.
  final DateTime? fechaVerificacion;

  /// Factory: mapea una fila desde la RPC.
  /// Depende de: Map<String, dynamic> con claves de la función SQL.
  /// No debe: lanzar excepciones si hay nulos; usa valores vacíos.
  factory PersonaFilaDataDto.desdeMapa(Map<String, dynamic> data) {
    return PersonaFilaDataDto(
      idPersona: _textoDesde(data, ['id_persona']),
      idPersonaDoc: _textoDesde(data, ['id_persona_doc', 'id']),
      pais: _textoDesde(data, ['pais', 'nombre_pais']),
      tipoDocumento: _textoDesde(data, ['tipo_documento', 'codigo']),
      numDocumento: _textoDesde(data, ['num_documento']),
      nombres: _textoDesde(data, ['nombres']),
      apellidoPaterno: _textoDesde(data, ['apellido_paterno']),
      apellidoMaterno: _textoDesde(data, ['apellido_materno']),
      verificado: data['verificado'] == true,
      fechaVerificacion: _fechaDesde(data['fecha_verificacion']),
    );
  }

  /// Helper: obtiene texto desde llaves alternativas.
  /// Depende de: Map<String, dynamic> con claves posibles.
  /// No debe: aplicar reglas de negocio.
  static String _textoDesde(
    Map<String, dynamic> data,
    List<String> llaves,
  ) {
    for (final llave in llaves) {
      if (data.containsKey(llave)) {
        return _texto(data[llave]);
      }
    }
    return '';
  }

  /// Helper: normaliza texto desde dynamic.
  /// Depende de: valor dynamic proveniente de la RPC.
  /// No debe: aplicar reglas de negocio ni formateo avanzado.
  static String _texto(dynamic value) {
    return value == null ? '' : value.toString().trim();
  }

  /// Helper: obtiene DateTime desde valor dynamic.
  /// Depende de: string ISO o DateTime desde Supabase.
  /// No debe: lanzar excepciones si el formato es inválido.
  static DateTime? _fechaDesde(dynamic value) {
    if (value == null) {
      return null;
    }
    if (value is DateTime) {
      return value;
    }
    if (value is String) {
      return DateTime.tryParse(value);
    }
    return null;
  }
}
