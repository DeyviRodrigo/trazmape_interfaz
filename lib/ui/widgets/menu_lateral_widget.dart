import 'package:flutter/material.dart';

/// Drawer del menú lateral con secciones fijas y listas estáticas.
/// Depende de: Flutter Material (Drawer, ListView, ListTile).
/// No debe: implementar navegación real ni leer configuración remota.
class MenuLateralWidget extends StatelessWidget {
  final String appName;
  final String userName;
  final String userRole;

  // Callbacks (por ahora vacíos o SnackBar). Luego los conectas a navegación real.
  final VoidCallback? onIniciarSesion;
  final VoidCallback? onCerrarSesion;

  // Selección opcional para resaltar ítems (futuro)
  final String? selectedItemId;

  const MenuLateralWidget({
    super.key,
    this.appName = 'TrazMAPE',
    this.userName = 'Carlos Ramirez',
    this.userRole = 'Administrador de Campo',
    this.onIniciarSesion,
    this.onCerrarSesion,
    this.selectedItemId,
  });

  /// Construye el Drawer con las 5 secciones requeridas.
  /// Depende de: Drawer, SafeArea, ListView.
  /// No debe: mutar estado global de navegación.
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            // =========================
            // Sección 1: Superior fija
            // =========================
            _HeaderFixed(appName: appName),

            const Divider(height: 1),

            // ==========================================
            // Secciones 2,3,4: Scroll (contenido dinámico)
            // ==========================================
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  // Sección 2: Formularios
                  _SectionTitle(title: 'FORMULARIOS'),
                  ..._buildFormItems(context),

                  const Divider(height: 24),

                  // Sección 3: Informe
                  _SectionTitle(title: 'INFORMES'),
                  ..._buildReportItems(context),

                  const Divider(height: 24),

                  // Sección 4: Funcionalidades (sin título)
                  ..._buildUtilityItems(context),
                ],
              ),
            ),

            const Divider(height: 1),

            // =========================
            // Sección 5: Usuario fija
            // =========================
            _UserFixed(
              userName: userName,
              userRole: userRole,
              onIniciarSesion: onIniciarSesion ??
                      () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Iniciar sesión (pendiente)')),
                    );
                  },
              onCerrarSesion: onCerrarSesion ??
                      () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cerrar sesión (pendiente)')),
                    );
                  },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFormItems(BuildContext context) {
    final items = List.generate(
      6,
          (i) => _MenuItemData(
        id: 'form_${i + 1}',
        label: 'Formulario ${i + 1}',
        icon: _formIconForIndex(i),
      ),
    );

    return items
        .map(
          (it) => _DrawerItem(
        label: it.label,
        icon: it.icon,
        isSelected: selectedItemId == it.id,
        onTap: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${it.label} (pendiente)')),
          );
        },
      ),
    )
        .toList();
  }

  List<Widget> _buildReportItems(BuildContext context) {
    final items = List.generate(
      7,
          (i) => _MenuItemData(
        id: 'rep_${i + 1}',
        label: 'Informe ${i + 1}',
        icon: _reportIconForIndex(i),
      ),
    );

    return items
        .map(
          (it) => _DrawerItem(
        label: it.label,
        icon: it.icon,
        isSelected: selectedItemId == it.id,
        onTap: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${it.label} (pendiente)')),
          );
        },
      ),
    )
        .toList();
  }

  List<Widget> _buildUtilityItems(BuildContext context) {
    // Sin título, como pediste
    final utilities = <_MenuItemData>[
      _MenuItemData(id: 'util_feedback', label: 'Dejar comentarios', icon: Icons.chat_bubble_outline),
      _MenuItemData(id: 'util_tema', label: 'Tema', icon: Icons.palette_outlined, trailingText: 'Oscuro'),
      _MenuItemData(id: 'util_idioma', label: 'Idioma', icon: Icons.language_outlined, trailingText: 'ES'),
    ];

    return utilities
        .map(
          (it) => _DrawerItem(
        label: it.label,
        icon: it.icon,
        isSelected: selectedItemId == it.id,
        trailingText: it.trailingText,
        onTap: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${it.label} (pendiente)')),
          );
        },
      ),
    )
        .toList();
  }

  IconData _formIconForIndex(int i) {
    // Un set simple de íconos distintos (placeholder)
    const icons = [
      Icons.description_outlined,
      Icons.article_outlined,
      Icons.assignment_outlined,
      Icons.fact_check_outlined,
      Icons.checklist_outlined,
      Icons.folder_outlined,
    ];
    return icons[i % icons.length];
  }

  IconData _reportIconForIndex(int i) {
    const icons = [
      Icons.bar_chart_outlined,
      Icons.pie_chart_outline,
      Icons.show_chart_outlined,
      Icons.stacked_line_chart_outlined,
      Icons.table_chart_outlined,
      Icons.query_stats_outlined,
      Icons.analytics_outlined,
    ];
    return icons[i % icons.length];
  }
}

class _HeaderFixed extends StatelessWidget {
  final String appName;

  const _HeaderFixed({required this.appName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          // Logo placeholder (reemplazas por Image.asset / Svg)
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.diamond_outlined, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              appName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserFixed extends StatelessWidget {
  final String userName;
  final String userRole;
  final VoidCallback onIniciarSesion;
  final VoidCallback onCerrarSesion;

  const _UserFixed({
    required this.userName,
    required this.userRole,
    required this.onIniciarSesion,
    required this.onCerrarSesion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Row(
        children: [
          // Avatar placeholder
          CircleAvatar(
            radius: 22,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: const Icon(Icons.person_outline),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userName, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  userRole,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.75),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Acciones de usuario',
            onSelected: (value) {
              if (value == 'login') onIniciarSesion();
              if (value == 'logout') onCerrarSesion();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'login', child: Text('Iniciar sesión')),
              PopupMenuItem(value: 'logout', child: Text('Cerrar sesión')),
            ],
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: Icon(Icons.more_vert),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: color,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final String? trailingText;

  const _DrawerItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    final selectedColor = Theme.of(context).colorScheme.primary;
    final baseColor = Theme.of(context).iconTheme.color ?? Colors.white;
    final iconColor = isSelected ? selectedColor : baseColor.withValues(alpha: 0.85);
    final textColor = isSelected ? selectedColor : (Theme.of(context).textTheme.bodyMedium?.color ?? Colors.white);

    return ListTile(
      dense: false,
      leading: Icon(icon, color: iconColor),
      title: Text(label, style: TextStyle(color: textColor)),
      trailing: trailingText != null
          ? Text(
        trailingText!,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.70),
        ),
      )
          : const Icon(Icons.chevron_right),
      onTap: onTap,
      selected: isSelected,
    );
  }
}

class _MenuItemData {
  final String id;
  final String label;
  final IconData icon;
  final String? trailingText;

  _MenuItemData({
    required this.id,
    required this.label,
    required this.icon,
    this.trailingText,
  });
}
