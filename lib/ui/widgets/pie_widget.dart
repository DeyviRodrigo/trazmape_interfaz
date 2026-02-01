import 'package:flutter/material.dart';

class PieApp extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  /// Altura ya calculada (ENTERA) de la barra (sin bottomInset).
  final double barHeight;

  /// Inset inferior del sistema (gestos, etc.)
  final double bottomInset;

  const PieApp({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    required this.barHeight,
    required this.bottomInset,
  });

  @override
  Widget build(BuildContext context) {
    final double iconSize = (barHeight * 0.34).clamp(18.0, 26.0);
    final double fontSize = (barHeight * 0.16).clamp(10.0, 12.0);

    return BottomAppBar(
      // ✅ SIN notch => nunca habrá “hoyo”
      child: SizedBox(
        height: barHeight + bottomInset,
        child: Padding(
          padding: EdgeInsets.only(bottom: bottomInset),
          child: LayoutBuilder(
            builder: (_, constraints) {
              final availableH = constraints.maxHeight;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _BottomItem(
                    label: 'Personal',
                    icon: Icons.people_outline,
                    isSelected: selectedIndex == 0,
                    onTap: () => onTap(0),
                    iconSize: iconSize,
                    fontSize: fontSize,
                    availableH: availableH,
                  ),
                  _BottomItem(
                    label: 'Seguridad',
                    icon: Icons.shield_outlined,
                    isSelected: selectedIndex == 1,
                    onTap: () => onTap(1),
                    iconSize: iconSize,
                    fontSize: fontSize,
                    availableH: availableH,
                  ),
                  _BottomItem(
                    label: 'Turnos',
                    icon: Icons.calendar_today_outlined,
                    isSelected: selectedIndex == 2,
                    onTap: () => onTap(2),
                    iconSize: iconSize,
                    fontSize: fontSize,
                    availableH: availableH,
                  ),
                  _BottomItem(
                    label: 'Reportes',
                    icon: Icons.receipt_long_outlined,
                    isSelected: selectedIndex == 3,
                    onTap: () => onTap(3),
                    iconSize: iconSize,
                    fontSize: fontSize,
                    availableH: availableH,
                  ),
                  _BottomItem(
                    label: 'Contacto',
                    icon: Icons.help_outline,
                    isSelected: selectedIndex == 4,
                    onTap: () => onTap(4),
                    iconSize: iconSize,
                    fontSize: fontSize,
                    availableH: availableH,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  final double iconSize;
  final double fontSize;
  final double availableH;

  const _BottomItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.iconSize,
    required this.fontSize,
    required this.availableH,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = Theme.of(context).iconTheme.color ?? Colors.white;
    final Color color = isSelected
        ? Theme.of(context).colorScheme.primary
        : baseColor.withOpacity(0.70);

    final double vPad = (availableH * 0.12).clamp(4.0, 8.0);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: vPad),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: iconSize),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: fontSize, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
