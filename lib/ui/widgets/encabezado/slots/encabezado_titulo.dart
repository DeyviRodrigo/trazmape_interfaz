import 'package:flutter/material.dart';

class EncabezadoTitulo extends StatelessWidget {
  final String titulo;

  const EncabezadoTitulo({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Text(titulo);
  }
}
