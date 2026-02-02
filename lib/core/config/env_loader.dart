/// Archivo: carga y valida variables de entorno.
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'env_keys.dart';

/// Configuración: carga y valida variables de entorno.
class EnvLoader {
  static Future<void> load() async {
    await dotenv.load(fileName: '.env');

    final supabaseUrl = dotenv.env[EnvKeys.supabaseUrl]; // EnvKeys (env_keys.dart)
    final supabaseAnonKey = dotenv.env[EnvKeys.supabaseAnonKey]; // EnvKeys (env_keys.dart)

    final bool faltaUrl = supabaseUrl == null || supabaseUrl.trim().isEmpty;
    final bool faltaAnonKey =
        supabaseAnonKey == null || supabaseAnonKey.trim().isEmpty;

    if (faltaUrl || faltaAnonKey) {
      throw Exception(
        'Faltan variables de entorno: ${EnvKeys.supabaseUrl} o ${EnvKeys.supabaseAnonKey}.',
      );
    }
  }
}
