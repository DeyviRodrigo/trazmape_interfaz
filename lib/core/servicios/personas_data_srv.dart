/// Archivo: servicio de datos para el listado DATA de personas.
import 'package:supabase_flutter/supabase_flutter.dart';

import '../dtos/persona_fila_data_dto.dart';

/// Servicio: consulta la RPC personas_data_listar.
/// Depende de: Supabase.instance.client.rpc y PersonaFilaDataDto.
/// No debe: contener lógica de UI ni validaciones de formulario.
class PersonasDataSrv {
  /// Método: lista personas según búsqueda y paginación.
  /// Depende de: RPC personas_data_listar y PersonaFilaDataDto.
  /// No debe: ejecutar select directos ni mutaciones.
  Future<List<PersonaFilaDataDto>> listar({
    String? query,
    int limit = 50,
    int offset = 0,
  }) async {
    final cliente = Supabase.instance.client;
    final String? q = query?.trim();
    final Map<String, dynamic> params = {
      'p_q': (q == null || q.isEmpty) ? null : q,
      'p_limit': limit,
      'p_offset': offset,
    };
    final respuesta = await cliente.rpc('personas_data_listar', params: params);
    final List<dynamic> filas = respuesta is List ? respuesta : <dynamic>[];
    return filas
        .whereType<Map<String, dynamic>>()
        .map(PersonaFilaDataDto.desdeMapa) // PersonaFilaDataDto (persona_fila_data_dto.dart)
        .toList();
  }
}
