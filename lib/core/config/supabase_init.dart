/// Archivo: inicialización de Supabase desde variables de entorno.
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'env_keys.dart';

/// Configuración: inicializa Supabase con variables de entorno.
class SupabaseInit {
  static Future<void> init() async {
    final supabaseUrl = dotenv.env[EnvKeys.supabaseUrl]; // EnvKeys (env_keys.dart)
    final supabaseAnonKey =
        dotenv.env[EnvKeys.supabaseAnonKey]; // EnvKeys (env_keys.dart)

    await Supabase.initialize(
      url: supabaseUrl ?? '',
      anonKey: supabaseAnonKey ?? '',
    );
  }
}
