import 'package:flutter/material.dart';

import 'bootstrap/bootstrap_widget.dart';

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

      home: const BootstrapWidget(), // BootstrapWidget (bootstrap_widget.dart)
    );
  }
}
