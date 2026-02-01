import 'package:flutter/material.dart';

import '../../ui/esquema/esquema_app.dart';
import '../../ui/esquemas/tipos/esquema_data.dart';
import '../../ui/widgets/encabezado/slots/encabezado_menu.dart';
import '../../ui/widgets/encabezado/slots/encabezado_titulo.dart';
import '../../ui/widgets/menu_lateral_widget.dart';

/// Vista de ejemplo para el tipo DATA.
/// Depende de: EsquemaData, EsquemaApp y MenuLateralWidget.
/// No debe: crear Scaffold propio fuera de EsquemaApp.
class EjemploDataWidget extends StatelessWidget {
  const EjemploDataWidget({super.key});

  /// Construye una PlantillaUI tipo DATA con contenido placeholder.
  /// Depende de: EsquemaData y widgets base de Flutter.
  /// No debe: ejecutar lógica de negocio real.
  @override
  Widget build(BuildContext context) {
    final plantilla = EsquemaData.construir(
      menu: Builder(
        builder: (ctx) => EncabezadoMenu(
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      titulo: const EncabezadoTitulo(titulo: 'Ejemplo DATA'),
      accionesEncabezado: [
        IconButton(
          tooltip: 'Refrescar',
          icon: const Icon(Icons.refresh),
          onPressed: () {},
        ),
      ],
      accionesSuperiores: _accionesSuperiores(),
      contenidoPrincipal: _contenidoPrincipal(),
      accionesFlotantes: _accionesFlotantes(),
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
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Buscar por nombre o ID',
              filled: true,
              fillColor: Colors.black.withValues(alpha: 0.15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.keyboard_arrow_down),
                  label: const Text('Seleccionar Sede'),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list),
                label: const Text('Filtros'),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _contenidoPrincipal() {
    return Center(
      child: Text(
        'Tabla',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    );
  }

  static Widget _accionesFlotantes() {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 16),
        child: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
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
