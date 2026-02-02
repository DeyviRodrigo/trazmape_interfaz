/// Archivo: punto de entrada de la aplicación.
import 'package:flutter/material.dart';

import 'bootstrap/bootstrap_page.dart';
import 'core/config/env_loader.dart';
import 'core/config/supabase_init.dart';

/// Entrada principal de la app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EnvLoader.load(); // EnvLoader (env_loader.dart)
  await SupabaseInit.init(); // SupabaseInit (supabase_init.dart)

  runApp(const MyApp());
}

/// App: configuración base y pantalla inicial.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TrazMAPE - Base UI',

      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),

      home: const BootstrapWidget(), // BootstrapWidget (bootstrap_page.dart)
    );
  }
}
