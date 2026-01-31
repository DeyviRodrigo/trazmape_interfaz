import 'package:flutter/material.dart';

class ContenidoApp extends StatelessWidget {
  final int selectedIndex;

  /// Separación del botón respecto al borde inferior del CONTENIDO (body).
  final double fabBottomGap;

  const ContenidoApp({
    super.key,
    required this.selectedIndex,
    this.fabBottomGap = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false, // evita padding extra inferior (la barra inferior ya ocupa su espacio)
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: Text('Contenido: $selectedIndex'),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(right: 16, bottom: fabBottomGap),
              child: FloatingActionButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Botón + (prueba)')),
                  );
                },
                child: const Icon(Icons.add),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
