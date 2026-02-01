import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_informe.dart';
import '../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Page: ejemplo tipo INFORME usando el esquema base.
class EjemploInformeWidget extends StatelessWidget {
  const EjemploInformeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaInforme.construir( // EsquemaInforme (esquema_informe.dart)
      menu: Builder(
        builder: (ctx) => EncabezadoMenu( // EncabezadoMenu (encabezado_menu.dart)
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      titulo: const EncabezadoTitulo( // EncabezadoTitulo (encabezado_titulo.dart)
        titulo: 'Ejemplo INFORME',
      ),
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

    return EsquemaApp( // EsquemaApp (esquema_app.dart)
      plantilla: plantilla,
      drawer: const MenuLateralWidget(), // MenuLateralWidget (menu_lateral_widget.dart)
    );
  }

  /// Organismo: acciones superiores (resumen).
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

  /// Organismo: contenido principal (placeholder).
  static Widget _contenidoPrincipal() {
    return const Center(
      child: Text(
        'Dashboard',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  /// Organismo: accesos directos (appSheet).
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

/// Molécula: botón de acceso directo estilo appSheet.
class _AccesoDirectoAppSheet extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _AccesoDirectoAppSheet({
    required this.label,
    required this.icon,
    required this.onTap,
  });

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
