import 'package:flutter/material.dart';
import 'ui/esquema/esquema_app.dart';

void main() {
  runApp(const MyApp());
}

/// App raíz: configura tema y define la primera pantalla (EsquemaApp).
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
      home: const EsquemaApp(
        title: 'Directorio',
      ),
    );
  }
}
