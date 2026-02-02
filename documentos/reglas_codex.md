# REGLAS_CODEX.md — Reglas obligatorias (NO ROMPER ESTRUCTURA)

Estas reglas son de cumplimiento obligatorio.  
Antes de cambiar código, Codex debe leer: `docs/ESTRUCTURA.md` + este archivo.

---

## 1) Prohibiciones (estrictas)
- No mover archivos de carpeta.
- No renombrar clases/archivos, a menos que el prompt lo indique explícitamente.
- No fusionar Secciones con Widgets.
- No reescribir la arquitectura ni “simplificar” estructura sin permiso.
- No crear carpetas nuevas fuera de las definidas en `docs/ESTRUCTURA.md`.
- No duplicar `Scaffold` por tipo de pantalla (DATA/FORM/DETALLE/INFORME).
- No reemplazar composición por herencia sin permiso.
- No introducir estado global (providers, singletons, etc.) sin que se pida.
- No “optimizar” UI cambiando layout/estilos si no se solicita.

---

## 2) Arquitectura fija (innegociable)
- `EsquemaApp` (Scaffold base) **solo ensambla 3 secciones**:
  - Encabezado
  - Contenido
  - Pie
- `PlantillaUI` define **qué piezas** van en Encabezado/Contenido/Pie.
- Las **Secciones** traducen `PlantillaUI` -> Widgets.
- Los **Widgets** son UI pura (sin lógica de negocio ni acceso a datos).

---

## 3) Regla de cambios (proceso)
Cada vez que Codex haga un cambio:
1) Leer `docs/ESTRUCTURA.md` y respetar rutas/roles.
2) Cambiar solo lo solicitado.
3) No cambiar nombres ni mover archivos salvo instrucción explícita.
4) Verificar compilación (si aplica).
5) Actualizar documentación (ver sección 5).

---

## 4) Estándar de comentarios (OBLIGATORIO)
Este estándar se aplica cuando Codex:
- crea archivos nuevos, o
- edita archivos existentes, o
- reordena contenido.

### 4.1 Encabezado de archivo/clase principal
- Solo 1 línea breve explicando qué es (sin listar dependencias).
  Ejemplo:
  /// Page: ejemplo tipo DATA usando el esquema base.

### 4.2 Comentarios de dependencias (solo internos)
- NO listar dependencias arriba (se entiende por imports).
- Las dependencias se comentan **solo cuando se llama algo de otro archivo del proyecto**.
- El comentario debe ir **en la MISMA línea donde se llama** a la clase/función.
- Formato exacto:
  EsquemaData.construir( // EsquemaData (esquema_data.dart)

✅ Ejemplos correctos:
- final plantilla = EsquemaData.construir( // EsquemaData (esquema_data.dart)
- return EsquemaApp( // EsquemaApp (esquema_app.dart)
- drawer: const MenuLateralWidget(), // MenuLateralWidget (menu_lateral_widget.dart)
- builder: (ctx) => EncabezadoMenu( // EncabezadoMenu (encabezado_menu.dart)

❌ Ejemplos prohibidos:
- Comentario en la línea anterior
- Listas largas de dependencias
- “Depende de: ninguna”
- Dependencias de librerías (Flutter, Material, etc.)

### 4.3 Comentarios mínimos por bloques
- Se permiten comentarios cortos tipo:
  /// Organismo: acciones superiores (buscador + filtros).
- No agregar listas extensas ni reglas “No debe” en cada función.

---

## 5) Documentación obligatoria (control del proyecto)
Al finalizar cualquier modificación de código, Codex debe actualizar:

### 5.1 `docs/ESTRUCTURA.md`
- Debe listar árbol de carpetas/archivos (con tabulación).
- En cada archivo, enumerar:
  - clases principales
  - funciones principales
  - propósito de cada clase (1 línea)
- Mantener esta estructura como inventario versión actual.

### 5.2 `docs/ESTADO_ACTUAL_APP.md` (solo si cambió arquitectura/estructura)
- Actualizar solo si se agrega o cambia una regla estructural.

---

## 6) Criterio de seguridad (si hay duda)
Si algo no está claro o el cambio puede romper estructura:
- NO improvisar.
- Mantener el código como está y reportar el riesgo en la salida.

---

## 7) Naming y control por ESTRUCTURA.md (OBLIGATORIO)

- Pages: siempre `*_page.dart` y clase `AlgoPage`. Prohibido “Widget” en Pages.
- Componentes UI:
  - `*_org.dart` -> `AlgoOrg`
  - `*_mol.dart` -> `AlgoMol`
  - `*_atom.dart` -> `AlgoAtom`

Regla: `docs/ESTRUCTURA.md` es la fuente de verdad.
- Codex no puede mover/renombrar/crear archivos o carpetas si no actualiza primero `docs/ESTRUCTURA.md`
  y si el prompt no lo autoriza.
- Cualquier cambio estructural debe reflejarse al final en `docs/ESTRUCTURA.md`.