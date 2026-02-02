<!-- Documento: contrato de estructura UI (TrazMAPE). -->
# CONTRATO_ARQUITECTURA.md — Contrato de estructura UI (TrazMAPE)

Este documento define la estructura UI actual.  
Regla: si una propuesta contradice este contrato, NO se implementa sin actualizar este contrato primero.

---

## 0) Objetivo
Construir una UI modular, escalable y personalizable, donde:
- Cada pantalla se arma con un **esquema** repetible.
- Se pueda **reutilizar** UI en piezas pequeñas (widgets).
- En el futuro se pueda **configurar** (por usuario/rol) desde BD sin reescribir toda la app.

---

## 1) Vocabulario y naming (estricto)

### 1.1 Pag (pantalla navegable)
- Archivo: `*_pag.dart`
- Clase principal: `AlgoPag`
- Regla: una pagina representa una pantalla del Navigator.
- Prohibido: usar sufijo `Widget` en paginas.

### 1.2 Carpetas base de UI
- Base: `lib/paginas/`
- Subcarpetas:
    - `lib/paginas/organismos/`
    - `lib/paginas/moleculas/`
    - `lib/paginas/atomos/`

### 1.3 Componentes UI (por nivel)
Todos son Widgets de Flutter, pero el nombre indica el nivel:

- Organismo:
    - Archivo: `*_org.dart`
    - Clase: `AlgoOrg`
- Molécula:
    - Archivo: `*_mol.dart`
    - Clase: `AlgoMol`
- Átomo:
    - Archivo: `*_atom.dart`
    - Clase: `AlgoAtom`

Regla: si un componente está en archivo propio, debe usar el sufijo de nivel.
---

## 2) Estructura fija: 3 secciones (no negociable)
Toda pantalla “del sistema” se construye con 3 secciones:

1) **Encabezado** (AppBar)
2) **Contenido** (Body)
3) **Pie** (Bottom)

El menú lateral (Drawer) NO es una sección; es un accesorio del Scaffold.

---

## 3) Responsabilidades por capa (quién hace qué)

### 3.1 EsquemaApp (Scaffold base)
- Arma el `Scaffold`.
- Renderiza: encabezado, contenido y pie a partir de una `PlantillaUI`.
- Recibe `drawer` opcional.
- NO decide contenido de negocio.
- NO define estilos específicos de módulos.

### 3.2 PlantillaUI (modelo de “receta”)
- Es un modelo que describe qué va en:
    - Encabezado (menu/titulo/acciones)
    - Contenido (acciones superiores / principal / flotantes)
    - Pie (accesos directos o botones de procesamiento)
- No contiene Widgets complejos de negocio; solo estructura.

### 3.3 Esquemas por tipo (DATA/FORMULARIO/DETALLE/INFORME)
- Son constructores (“recetas”) que devuelven una `PlantillaUI`.
- Definen qué piezas son obligatorias u opcionales por tipo.

### 3.4 Secciones (traducción PlantillaUI -> Widgets)
- “Adaptadores” que traducen el modelo `PlantillaUI` a Widgets reales.
- No deben contener lógica de negocio.
- Solo render y decisiones UI simples (ej: si hay botones de procesamiento, ocultar accesos directos).

### 3.5 Widgets (UI pura)
- Piezas visuales reutilizables.
- Sin lógica de negocio.
- Sin acceso a datos.
- Sin navegación compleja (salvo callbacks).

---

## 4) Tipos de pantalla y reglas (AppSheet-like)
### 4.1 DATA
- Encabezado: menú + título + acciones (globales y propias de la data)
- Contenido: acciones superiores + tabla/lista + FAB (+)
- Pie: accesos directos (botones principales)

### 4.2 FORMULARIO
- Encabezado: solo título (sin menú lateral)
- Contenido: formulario
- Pie: botones de procesamiento (guardar/deshacer/enviar)
- Drawer: NO existe

### 4.3 DETALLE
- Encabezado: título + acciones (editar/eliminar)
- Contenido: datos llenados (solo lectura o editable)
- Pie: botón simple (salir/volver)
- Drawer: NO existe

### 4.4 INFORME
- Encabezado: menú + título + acciones (imprimir/guardar/filtros/etc.)
- Contenido: dashboard/visualización
- Pie: accesos directos
- Drawer: existe

---

## 5) Regla del Drawer (menú lateral)
- El Drawer solo existe en tipos: **DATA** e **INFORME**.
- En **FORMULARIO** y **DETALLE** el Drawer es `null` y no se renderiza botón menú.
- Abrir Drawer se hace mediante botón menú en encabezado (con `Builder` cuando sea necesario).

---

## 6) Personalización futura (sin implementarlo aún)
Este contrato prepara el terreno para:
- Lista de formularios/informes desde BD.
- Permisos por rol/usuario.
- “Fijar en pie” desde menú lateral (preferencias por usuario).
- Sincronización local ↔ Supabase y control de versiones.

IMPORTANTE:
- Estas ideas viven en `docs/BACKLOG_UI.md`.
- No se implementan solo por existir aquí; se implementan solo cuando el prompt lo ordena.

---

## 7) Reglas para cambios
- Si un cambio requiere modificar esta estructura, primero se actualiza este contrato.
- Cambios deben ser pequeños, por archivo, y actualizando `docs/ESTRUCTURA.md`.
- No se permite “refactor grande” sin pasos.

---

## 8) Estándar de comentarios (resumen)
Se usa el estándar definido en `docs/REGLAS_CODEX.md`.
- Comentario de dependencia solo inline en la misma línea de llamada a clases/funciones de otros archivos.

---
