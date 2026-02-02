/// Archivo: molécula de tabla/lista para DATA personas.
import 'package:flutter/material.dart';

import '../../../../core/dtos/persona_fila_data_dto.dart';

/// Molécula: tabla de personas sin imágenes.
/// Depende de: PersonaFilaDataDto.
/// No debe: ejecutar consultas ni lógica de negocio.
class TablaPersonasDataMol extends StatelessWidget {
  /// Constructor: recibe filas y callback opcional.
  /// Depende de: PersonaFilaDataDto.
  /// No debe: mutar la lista ni filtrar datos.
  const TablaPersonasDataMol({
    super.key,
    required this.filas,
    this.onRowTap,
  });

  /// Filas para renderizar.
  final List<PersonaFilaDataDto> filas;

  /// Callback opcional al tocar fila.
  final ValueChanged<PersonaFilaDataDto>? onRowTap;

  /// Build: renderiza DataTable con scroll horizontal.
  /// Depende de: tema activo para estilos.
  /// No debe: ejecutar navegación ni consultas.
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              columns: const [
                DataColumn(label: Text('País')),
                DataColumn(label: Text('Tipo doc')),
                DataColumn(label: Text('N° doc')),
                DataColumn(label: Text('Nombres')),
                DataColumn(label: Text('Apellido paterno')),
                DataColumn(label: Text('Apellido materno')),
                DataColumn(label: Text('Verificado')),
                DataColumn(label: Text('Fecha verificación')),
              ],
              rows: filas.map((fila) {
                return DataRow(
                  onSelectChanged: onRowTap == null
                      ? null
                      : (_) => onRowTap!(fila),
                  cells: [
                    DataCell(Text(fila.pais)),
                    DataCell(Text(fila.tipoDocumento)),
                    DataCell(Text(fila.numDocumento)),
                    DataCell(Text(fila.nombres)),
                    DataCell(Text(fila.apellidoPaterno)),
                    DataCell(Text(fila.apellidoMaterno)),
                    DataCell(Text(fila.verificado ? 'Sí' : 'No')),
                    DataCell(Text(_formatearFecha(fila.fechaVerificacion))),
                  ],
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  /// Helper: formatea fecha en dd MMM yyyy, HH:mm.
  /// Depende de: DateTime local.
  /// No debe: acceder a servicios externos.
  String _formatearFecha(DateTime? fecha) {
    if (fecha == null) {
      return '';
    }
    final DateTime local = fecha.toLocal();
    const meses = [
      'ene',
      'feb',
      'mar',
      'abr',
      'may',
      'jun',
      'jul',
      'ago',
      'sep',
      'oct',
      'nov',
      'dic',
    ];
    final String dia = local.day.toString().padLeft(2, '0');
    final String mes = meses[local.month - 1];
    final String anio = local.year.toString();
    final String hora = local.hour.toString().padLeft(2, '0');
    final String minuto = local.minute.toString().padLeft(2, '0');
    return '$dia $mes $anio, $hora:$minuto';
  }
}
