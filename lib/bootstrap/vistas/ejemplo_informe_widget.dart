import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_informe.dart';
import '../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo INFORME.
/// Depende de: EsquemaInforme, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploInformeWidget extends StatelessWidget {
  const EjemploInformeWidget({super.key});

  /// Construye una PlantillaUI tipo INFORME con contenido placeholder.
  /// Depende de: EsquemaInforme y widgets base de Flutter.
  /// No debe: ejecutar reportes reales.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaInforme.construir(
      menu: Builder(
        builder: (ctx) => EncabezadoMenu(
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo INFORME'),
      accionesEncabezado: [
        IconButton(
          tooltip: 'Imprimir',
          icon: const Icon(Icons.print_outlined),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Filtrar',
          icon: const Icon(Icons.filter_alt_outlined),
          onPressed: () {},
        ),
      ],
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accesosDirectos: _accesosDirectos(),
    );

    return EsquemaApp(
      plantilla: plantilla,
      drawer: const MenuLateralWidget(),
    );
  }

  static Widget _accionesSuperiores() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: const [
          Icon(Icons.analytics_outlined),
          SizedBox(width: 8),
          Text('Resumen de indicadores'),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Dashboard',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  static List<Widget> _accesosDirectos() {
    return [
      _AccesoDirectoAppSheet(
        label: 'Personal',
        icon: Icons.people_outline,
        onTap: () {},
      ),
      _AccesoDirectoAppSheet(
        label: 'Seguridad',
        icon: Icons.shield_outlined,
        onTap: () {},
      ),
      _AccesoDirectoAppSheet(
        label: 'Turnos',
        icon: Icons.calendar_today_outlined,
        onTap: () {},
      ),
      _AccesoDirectoAppSheet(
        label: 'Reportes',
        icon: Icons.receipt_long_outlined,
        onTap: () {},
      ),
      _AccesoDirectoAppSheet(
        label: 'Contacto',
        icon: Icons.help_outline,
        onTap: () {},
      ),
    ];
  }
}

/// Botón de acceso directo estilo appSheet.
/// Depende de: Flutter Material (InkWell, Icon, Text).
/// No debe: ejecutar lógica de negocio.
class _AccesoDirectoAppSheet extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _AccesoDirectoAppSheet({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  /// Construye el botón para el pie de página.
  /// Depende de: ThemeData para colores.
  /// No debe: modificar estado global.
  @override
  Widget build(BuildContext context) {
    final baseColor = Theme.of(context).iconTheme.color ?? Colors.white;
    final color = baseColor.withValues(alpha: 0.85);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(color: color, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
