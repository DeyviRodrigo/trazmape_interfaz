import 'package:flutter/material.dart';

import 'bootstrap/bootstrap_pag.dart';

/// Entrada principal de la app.
void main() => runApp(const MyApp());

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

      home: const BootstrapPag(), // BootstrapPag (bootstrap_pag.dart)
    );
  }
}
