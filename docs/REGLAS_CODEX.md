# Reglas obligatorias para Codex (NO ROMPER ESTRUCTURA)

## 1) Prohibiciones
- No mover archivos de carpeta.
- No renombrar clases/archivos sin que se indique explícitamente.
- No fusionar secciones con widgets.
- No reescribir arquitectura sin permiso.
- No crear nuevas carpetas fuera de lo definido.
- No duplicar Scaffolds por tipo de pantalla.

## 2) Arquitectura fija
- `EsquemaApp` (Scaffold base) SOLO ensambla 3 secciones.
- `PlantillaUI` define qué va en Encabezado/Contenido/Pie.
- Secciones traducen `PlantillaUI` -> Widgets.
- Widgets son UI pura; no lógica de negocio.

## 3) Documentación obligatoria
- Encima de cada clase y función: explicar:
    - Para qué sirve
    - De qué depende (imports / modelos)
    - Qué NO debe hacer

## 4) Control de cambios
- Al finalizar cualquier modificación, actualizar `docs/ESTRUCTURA.md`
    - listar carpetas/archivos
    - para cada archivo enumerar clases y funciones principales
    - para cada clase indicar: propósito + dependencias
