# Estado actual de la app (versión actual)

## Objetivo
La app se organiza alrededor de un **Esquema base (Scaffold)** con 3 secciones:
1) Encabezado
2) Contenido
3) Pie de página

El Esquema base NO sabe si la pantalla es Data/Formulario/Detalle/Informe.
Eso se define mediante una **PlantillaUI**.

## Principio
- `EsquemaApp` solo ensambla.
- Los tipos de UI (data, formulario, detalle, informe) generan una `PlantillaUI`.
- Cada widget es atómico y reutilizable.

## PlantillaUI
Define qué va en cada sección:
- EncabezadoUI: menu, titulo, acciones
- ContenidoUI: accionesSuperiores, principal, accionesFlotantes
- PieUI: accesosDirectos, procesamiento
