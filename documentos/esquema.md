# 🚨 REGLAS DE ARQUITECTURA (NO ROMPER) — TrazMAPE UI Base
**Objetivo:** mantener el proyecto “atomizado”, reutilizable y fácil de personalizar, sin que una IA (Codex u otra) reorganice la estructura ni mezcle responsabilidades.

> **Regla de oro:**  
> **`EsquemaApp` solo ENSAMBLA 3 secciones (encabezado, contenido, pie).**  
> Nada de UI compleja ni lógica de negocio dentro de `EsquemaApp`.

---

## 1) Estructura de carpetas (hasta esta etapa)
lib/
main.dart

ui/
esquema/
esquema_app.dart

secciones/
seccion_encabezado.dart
seccion_contenido.dart
seccion_pie.dart

widgets/
encabezado_app.dart
contenido_app.dart
pie_app.dart
menu_lateral_app.dart

### Prohibido
- Crear carpetas nuevas sin necesidad (ej. `screens/`, `pages/`, `layouts/`) en esta etapa.
- Mover archivos de estas carpetas.
- Renombrar clases o archivos sin actualizar TODO el proyecto consistentemente.

---

## 2) Qué contiene cada archivo (CONTRATO)
### `main.dart`
**Debe contener:**
- `runApp(MyApp)`
- `MaterialApp(...)`
- `home: EsquemaApp(title: ...)`

**No debe contener:**
- Drawer, BottomBar, lógica de UI compleja, ni navegación avanzada.

---

### `ui/esquema/esquema_app.dart`
**Rol:** ensamblador principal (Scaffold).  
**Debe:**
- Calcular solo lo mínimo de layout global (ej. `barHeight`, `bottomInset`).
- Instanciar las 3 secciones:
    - `SeccionEncabezadoApp`
    - `SeccionContenidoApp`
    - `SeccionPieApp`
- Construir `Scaffold` con:
    - `appBar: encabezado.appBar(context)`
    - `drawer: encabezado.drawer(context)`
    - `body: contenido.body(context)`
    - `bottomNavigationBar: pie.bar(context)`

**No debe:**
- Importar widgets directamente del menú/pie/contenido, excepto a través de secciones.
- Tener ListTiles, ítems de menú, botones, lógica de “fijar”, ni UI específica de formularios/informes.
- Tener `ListView` ni estructuras grandes de widgets.

**Subcontiene permitido:**
- Función/constantes de cálculo de tamaños (barHeight)
- `_selectedIndex` y `_onItemTapped()` (estado mínimo de navegación actual)

---

### `ui/secciones/seccion_encabezado.dart`
**Rol:** “encargado” de la sección superior.  
**Debe:**
- Importar y usar:
    - `EncabezadoApp` (AppBar)
    - `MenuLateralApp` (Drawer)
- Exponer 2 métodos:
    - `PreferredSizeWidget appBar(BuildContext context)`
    - `Widget drawer(BuildContext context)`
- Recibir configuraciones simples (title, userName, userRole, actions opcionales)

**No debe:**
- Construir listas de formularios/informes (eso vive en `MenuLateralApp`).
- Tener lógica de negocio (permisos, BD, etc.) en esta etapa.

---

### `ui/secciones/seccion_contenido.dart`
**Rol:** “encargado” del cuerpo.  
**Debe:**
- Importar y usar `ContenidoApp`
- Exponer:
    - `Widget body(BuildContext context)`
- Recibir `selectedIndex` y parámetros simples (ej. `fabBottomGap`)

**No debe:**
- Conocer Drawer o Pie.
- Conocer BD o roles.

---

### `ui/secciones/seccion_pie.dart`
**Rol:** “encargado” del pie (bottom navigation).  
**Debe:**
- Importar y usar `PieApp`
- Exponer:
    - `Widget bar(BuildContext context)`
- Recibir `selectedIndex`, `onTap`, `barHeight`, `bottomInset`

**No debe:**
- Conocer Drawer o contenido.
- Conocer BD o roles.

---

## 3) Widgets atómicos (UI pura)
### `ui/widgets/encabezado_app.dart`
**Debe:**
- Ser un `StatelessWidget` que devuelva `AppBar`
- Tener:
    - `automaticallyImplyLeading: true` (para abrir drawer del scaffold)
    - `title` y `actions` opcionales

**No debe:**
- Construir Drawer.
- Manejar navegación compleja.
- Tener lógica de permisos/BD.

---

### `ui/widgets/contenido_app.dart`
**Debe:**
- Ser UI pura del body
- Tener layout `SafeArea(bottom:false)` + `Stack`
- Mostrar contenido temporal (ej. `Text('Contenido: $selectedIndex')`)
- Contener FAB (por ahora) pegado al borde inferior del body con `Align`

**No debe:**
- Manejar estado global, BD o configuración del menú/pie.

---

### `ui/widgets/pie_app.dart`
**Debe:**
- Renderizar el pie
- Soportar responsive con `barHeight + bottomInset`
- Tener íconos claros (ideal: outline vs filled en selected)

**No debe:**
- Saber qué es un formulario/informe (solo “items de navegación”).
- Tener lógica de “pin/unpin” ni persistencia.

---

### `ui/widgets/menu_lateral_app.dart`
**Debe:**
- Construir el Drawer completo con 5 secciones:
    1) Header fijo (logo + “TrazMAPE”)
    2) Formularios (scroll)
    3) Informe (scroll)
    4) Funcionalidades (scroll, sin título)
    5) Usuario fijo (acciones)
- Tener separadores entre secciones

**No debe (por ahora):**
- Implementar carpetas/organización avanzada (solo documentado en MD).
- Implementar persistencia/BD.
- Implementar lógica real de navegación (usar callbacks o snackbars de placeholder).

**Subcontiene permitido:**
- Widgets privados tipo `_SectionTitle`, `_DrawerItem`, `_UserFixed`, etc.
- Callbacks opcionales (ej. `onPinToBottomBar`) **sin manejar estado global**

---

## 4) Regla crítica para cambios futuros (como “Fijar al pie”)
### ✅ Permitido:
- Agregar **callbacks** en `MenuLateralApp`:
    - `onPinItem(String itemId)`
- Agregar parámetros en `PieApp` para renderizar lista dinámica **cuando toque**.

### ❌ Prohibido:
- Meter “lista de botones fijados” dentro de `MenuLateralApp` o `PieApp`
- Guardar estado dentro del widget de menú/pie
- Reescribir `EsquemaApp` para meter lógica del pin

> **Cuando llegue el momento**, la lógica de “pin/unpin” vive en un **modelo/servicio** (todavía NO se crea ahora, solo se respeta el lugar correcto).

---

## 5) Normas para usar Codex (o cualquier IA)
1) **No renombrar clases/archivos** si no se pide explícitamente.
2) **No mover archivos de carpeta** sin pedirlo explícitamente.
3) **No fusionar secciones y widgets** (no mezclar `seccion_*` con `widgets/*`).
4) **No meter lógica de BD/permisos** en widgets de UI pura.
5) **Cambios pequeños, aislados**: un archivo por vez.
6) Si un cambio requiere tocar 3+ archivos, hacerlo **en pasos** y explicar el motivo.

---

## 6) Resumen (en una frase)
**EsquemaApp = ensamblador**  
**Secciones = administran “qué va”**  
**Widgets = dibujan “cómo se ve”**

Si se respeta esto, el proyecto crece sin volverse un caos y luego se puede personalizar desde BD sin reescribir todo.
