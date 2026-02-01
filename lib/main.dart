import 'package:flutter/material.dart';

import 'bootstrap/bootstrap_widget.dart';

/// Punto de entrada de la app.
/// Depende de: BootstrapWidget como pantalla inicial.
/// No debe: construir PlantillaUI directamente.
void main() {
  runApp(const MyApp());
}

/// App raíz: configura tema y define la primera pantalla (BootstrapWidget).
/// Depende de: MaterialApp y BootstrapWidget.
/// No debe: instanciar EsquemaApp en esta capa.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Construye el MaterialApp con el bootstrap como home.
  /// Depende de: ThemeData y BootstrapWidget.
  /// No debe: definir pantallas de tipo esquema directamente.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TrazMAPE - Base UI',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const BootstrapWidget(),
    );
  }
}
