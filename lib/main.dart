import 'package:flutter/material.dart';

import 'bootstrap/bootstrap_widget.dart';

/// Entrada de la app.
void main() => runApp(const MyApp());

/// Widget raíz: tema + pantalla inicial (Bootstrap).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TrazMAPE - Base UI',

      // Tema global (temporal).
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),

      // Navegador interno para ver ejemplos (data/form/detalle/informe).
      home: const BootstrapWidget(),
    );
  }
}
