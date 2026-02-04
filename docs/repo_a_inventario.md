# Inventario Repo A (Flutter)

## 1) Resumen ejecutivo (10–15 líneas)
1. La app inicia en `lib/main.dart` y monta `BootstrapWidget`, que actualmente redirige al formulario de registro de personas (`RegistroPersonasPag`).
2. El flujo principal implementado hoy es el **registro de personas** con verificación de documento y modo manual, alojado en `lib/paginas/organismos/registro_personas_org.dart`.
3. La UI está organizada con una plantilla base (`PlantillaUI`) y un layout (`EsquemaApp`) que ensamblan encabezado, contenido y pie en `lib/ui/`.
4. Existen **esquemas de pantalla** reutilizables para tipos “Data”, “Informe”, “Detalle” y “Formulario” en `lib/ui/esquemas/tipos/`.
5. Hay **vistas de ejemplo** en `lib/bootstrap/vistas/` que demuestran estos esquemas (DATA, INFORME, DETALLE, FORMULARIO), aunque no están conectadas por rutas.
6. La app usa **Supabase** para consultas y RPC en el flujo de registro, inicializado en `lib/core/config/supabase_init.dart`.
7. Se cargan variables de entorno desde `.env` usando `flutter_dotenv` en `lib/core/config/env_loader.dart`.
8. La navegación es mínima: `MaterialApp` sin rutas nombradas; se usa `Navigator.maybePop` para volver en el formulario.
9. La UI de formulario sigue un patrón de átomos, moléculas y organismos en `lib/paginas/atomos`, `moleculas`, `organismos`.
10. Se observa un menú lateral reutilizable (`MenuLateralWidget`) con secciones fijas, usado en vistas de ejemplo.
11. No se detectan capas de repositorios/servicios formales; las consultas a Supabase están acopladas a widgets de UI.
12. No se detectan pruebas automáticas relacionadas con el flujo principal en `test/`.

## 2) Estructura de carpetas (solo lo relevante)
```
lib/
  main.dart
  bootstrap/
    bootstrap_page.dart
    vistas/
      ejemplo_data_page.dart
      ejemplo_detalle_page.dart
      ejemplo_formulario_page.dart
      ejemplo_informe_page.dart
  core/
    config/
      env_keys.dart
      env_loader.dart
      supabase_init.dart
  paginas/
    atomos/
      boton_primario_atom.dart
      boton_secundario_atom.dart
      campo_fecha_atom.dart
      campo_seleccion_atom.dart
      campo_texto_atom.dart
      enlace_texto_atom.dart
      tarjeta_seccion_atom.dart
    formularios/
      registro_personas_pag.dart
    moleculas/
      banner_verificacion_mol.dart
      barra_acciones_pie_mol.dart
      seccion_doc_identidad_mol.dart
      seccion_info_personal_mol.dart
    organismos/
      registro_personas_org.dart
  ui/
    esquema/
      esquema_app.dart
    esquemas/
      modelo/
        plantilla_ui.dart
      tipos/
        esquema_data.dart
        esquema_detalle.dart
        esquema_formulario.dart
        esquema_informe.dart
    secciones/
      seccion_contenido.dart
      seccion_encabezado.dart
      seccion_pie.dart
    widgets/
      contenido_widget.dart
      pie_widget.dart
      menu_lateral_widget.dart
      encabezado/
        encabezado_widget.dart
        constructor/
          encabezado_constructor.dart
        slots/
          encabezado_acciones.dart
          encabezado_menu.dart
          encabezado_titulo.dart
supabase/
  sql/
    personas_manual_verificacion.sql
assets/
  (no existe carpeta assets/; solo se declara .env en pubspec.yaml)
```

## 3) Inicialización y configuración
- **`lib/main.dart`**
  - Inicializa Flutter (`WidgetsFlutterBinding.ensureInitialized()`), carga env (`EnvLoader.load`) e inicializa Supabase (`SupabaseInit.init`).
  - `MaterialApp` usa `ThemeData(brightness: Brightness.dark, useMaterial3: true)`.
  - No hay `routes`; el `home` es `BootstrapWidget`.
- **Manejo de env**
  - Se carga `.env` con `flutter_dotenv` en `lib/core/config/env_loader.dart`.
  - Variables requeridas: `SUPABASE_URL` y `SUPABASE_ANON_KEY` (definidas en `lib/core/config/env_keys.dart`).
  - `.env` está declarado como asset en `pubspec.yaml`.
- **Supabase**
  - Se inicializa en `lib/core/config/supabase_init.dart` con `Supabase.initialize` y las llaves del `.env`.
- **Dependencias clave (arquitectura)**
  - `supabase_flutter`: acceso a Supabase y PostgREST.
  - `flutter_dotenv`: carga de configuración desde `.env`.
  - No hay paquetes de routing (go_router, auto_route, etc.) ni de state management (Provider/Riverpod/Bloc).

## 4) Navegación
- **Tipo de navegación**: `MaterialApp` sin rutas nombradas; navegación manual con `Navigator`.
- **Rutas declaradas**: no existen rutas nombradas ni declarativas.
- **Puntos de entrada/acciones**
  - `RegistroPersonasPag` tiene botón de volver (`Navigator.maybePop`) en su encabezado.
  - Las vistas de ejemplo usan drawer (`MenuLateralWidget`) abierto con `Scaffold.of(context).openDrawer()`.
  - Menú lateral y botones de ejemplo disparan `SnackBar` en lugar de navegación real.

## 5) Pantallas (LO MÁS IMPORTANTE)
> Heurística aplicada: archivos con `Page/Screen` o widgets con `Scaffold`.

### 5.1 `lib/paginas/formularios/registro_personas_pag.dart`
- **Widget principal**: `RegistroPersonasPag` (`StatefulWidget`).
- **Propósito**: pantalla principal del formulario “Registro de persona”.
- **Plantilla visual**: usa `EsquemaApp` + `PlantillaUI` con encabezado, contenido y pie.
  - Encabezado con botón de volver y acción de ayuda.
  - Pie con barra de acciones (`BarraAccionesPieMol`) solo cuando el formulario está activo.
- **Acciones**: volver, ayuda, cancelar, guardar.
- **Estado**: `setState` local para manejar `RegistroPersonasBarraEstado`.
- **Dependencias directas**: `EsquemaApp`, `PlantillaUI`, `EncabezadoTitulo`, `RegistroPersonasOrg`, `BarraAccionesPieMol`.

### 5.2 `lib/paginas/organismos/registro_personas_org.dart`
- **Widget principal**: `RegistroPersonasOrg` (`StatefulWidget`).
- **Propósito**: implementa la lógica y UI del formulario: carga países/tipos de documento, valida DNI, permite modo manual y guarda en Supabase.
- **Plantilla visual**: contenido con `SingleChildScrollView` + secciones (`SeccionDocIdentidadMol`, `SeccionInfoPersonalMol`) y `BannerVerificacionMol`.
- **Acciones**:
  - Validar documento (RPC a Supabase).
  - Registrar manualmente.
  - Guardar y cancelar (expuestos a la pantalla contenedora).
- **Estado**: `setState` local; controla banderas de modo manual, validación, selección de combos y textos.
- **Dependencias directas**: `supabase_flutter`, moléculas `SeccionDocIdentidadMol`, `SeccionInfoPersonalMol`, `BannerVerificacionMol`.

### 5.3 `lib/bootstrap/vistas/ejemplo_data_page.dart`
- **Widget principal**: `EjemploDataWidget` (`StatelessWidget`).
- **Propósito**: demo de esquema tipo DATA con buscador, filtros, FAB y accesos directos.
- **Plantilla visual**: `EsquemaData` + `EsquemaApp` con drawer.
- **Acciones**: buscar, seleccionar sede, filtros, refresh, FAB (+), accesos directos (placeholder).
- **Estado**: sin estado (stateless).
- **Dependencias directas**: `EsquemaData`, `EsquemaApp`, `EncabezadoMenu`, `EncabezadoTitulo`, `MenuLateralWidget`.

### 5.4 `lib/bootstrap/vistas/ejemplo_informe_page.dart`
- **Widget principal**: `EjemploInformeWidget` (`StatelessWidget`).
- **Propósito**: demo de esquema tipo INFORME con accesos directos.
- **Plantilla visual**: `EsquemaInforme` + `EsquemaApp` con drawer.
- **Acciones**: imprimir, filtrar, accesos directos (placeholder).
- **Estado**: sin estado (stateless).
- **Dependencias directas**: `EsquemaInforme`, `EsquemaApp`, `EncabezadoMenu`, `EncabezadoTitulo`, `MenuLateralWidget`.

### 5.5 `lib/bootstrap/vistas/ejemplo_detalle_page.dart`
- **Widget principal**: `EjemploDetalleWidget` (`StatelessWidget`).
- **Propósito**: demo de esquema tipo DETALLE con acciones de edición/eliminación.
- **Plantilla visual**: `EsquemaDetalle` + `EsquemaApp`.
- **Acciones**: editar, eliminar, salir.
- **Estado**: sin estado (stateless).
- **Dependencias directas**: `EsquemaDetalle`, `EsquemaApp`, `EncabezadoTitulo`.

### 5.6 `lib/bootstrap/vistas/ejemplo_formulario_page.dart`
- **Widget principal**: `EjemploFormularioWidget` (`StatelessWidget`).
- **Propósito**: demo de esquema tipo FORMULARIO con acciones de guardado/deshacer.
- **Plantilla visual**: `EsquemaFormulario` + `EsquemaApp`.
- **Acciones**: guardar, deshacer.
- **Estado**: sin estado (stateless).
- **Dependencias directas**: `EsquemaFormulario`, `EsquemaApp`, `EncabezadoTitulo`.

### 5.7 `lib/ui/esquema/esquema_app.dart`
- **Widget principal**: `EsquemaApp` (`StatefulWidget`) — *layout base con `Scaffold`*.
- **Propósito**: compone `AppBar`, `body`, `bottomNavigationBar` a partir de `PlantillaUI`.
- **Plantilla visual**: `Scaffold` con encabezado/contendio/pie.
- **Acciones**: delegadas a widgets internos.
- **Estado**: `StatefulWidget` pero sin estado propio (calcula alturas).
- **Dependencias directas**: `SeccionEncabezadoWidget`, `SeccionContenidoWidget`, `SeccionPieWidget`.

## 6) UI reutilizable (componentes)
- **Encabezado**
  - `lib/ui/widgets/encabezado/encabezado_widget.dart` (`EncabezadoWidget`): AppBar base.
  - `lib/ui/widgets/encabezado/constructor/encabezado_constructor.dart` (`ConstructorEncabezado`): arma encabezado con slots.
  - `lib/ui/widgets/encabezado/slots/encabezado_menu.dart` (`EncabezadoMenu`): botón de menú.
  - `lib/ui/widgets/encabezado/slots/encabezado_titulo.dart` (`EncabezadoTitulo`): título.
  - `lib/ui/widgets/encabezado/slots/encabezado_acciones.dart` (`EncabezadoAcciones`): utilitario de acciones.
- **Contenido y pie**
  - `lib/ui/widgets/contenido_widget.dart` (`ContenidoWidget`): layout con acciones superiores y flotantes.
  - `lib/ui/widgets/pie_widget.dart` (`PieWidget`): barra inferior para procesamiento o accesos directos.
- **Menú lateral**
  - `lib/ui/widgets/menu_lateral_widget.dart` (`MenuLateralWidget`): drawer con secciones de formularios/informes/utilidades.
- **Componentes del formulario (átomos/moléculas)**
  - Átomos (`lib/paginas/atomos/`): `BotonPrimarioAtom`, `BotonSecundarioAtom`, `CampoTextoAtom`, `CampoFechaAtom`, `CampoSeleccionAtom`, `EnlaceTextoAtom`, `TarjetaSeccionAtom`.
  - Moléculas (`lib/paginas/moleculas/`): `SeccionDocIdentidadMol`, `SeccionInfoPersonalMol`, `BannerVerificacionMol`, `BarraAccionesPieMol`.

## 7) Datos y dominio
- **Modelos/DTOs (por archivo)**
  - `lib/ui/esquemas/modelo/plantilla_ui.dart`: `PlantillaUI`, `EncabezadoUI`, `ContenidoUI`, `PieUI`.
  - `lib/paginas/organismos/registro_personas_org.dart`: `RegistroPersonasBarraEstado`.
  - `lib/paginas/moleculas/banner_verificacion_mol.dart`: `BannerVerificacionEstado`.
  - `lib/ui/widgets/menu_lateral_widget.dart`: `_MenuItemData` (modelo interno del drawer).
- **Repositorios/servicios**
  - No existe una capa de repositorios o servicios dedicada; las consultas a Supabase ocurren directamente en widgets (principalmente en `RegistroPersonasOrg`).
  - Configuración/servicios utilitarios: `EnvLoader` (`lib/core/config/env_loader.dart`) y `SupabaseInit` (`lib/core/config/supabase_init.dart`).
- **Supabase**
  - **Inicialización del cliente**: `SupabaseInit.init()` en `lib/core/config/supabase_init.dart`.
  - **Tablas consultadas** (en `RegistroPersonasOrg`): `paises`, `documentos_identidad`, `documentos_identidad_formatos`, `personas`, `persona_documentos`.
  - **RPCs usadas**: `DocsIdPeruDNI_consultor` en `RegistroPersonasOrg._validarDocumento()`.
  - **Flujo de autenticación**: no se observan llamadas de auth (login/logout/refresh) ni manejo de sesión.
  - **SQL local**: `supabase/sql/personas_manual_verificacion.sql` agrega columnas e índice a `persona_documentos`.

## 8) Flujos clave (si existen)
- **“Registro persona / verificación / modo manual”**
  - Archivos: `registro_personas_pag.dart` → `registro_personas_org.dart` → moléculas/átomos en `lib/paginas/moleculas` y `lib/paginas/atomos`.
  - Orden del flujo:
    1) `RegistroPersonasPag` renderiza `RegistroPersonasOrg`.
    2) `RegistroPersonasOrg` carga países (`paises`) y tipos de documento (`documentos_identidad`) desde Supabase.
    3) Usuario valida documento → RPC `DocsIdPeruDNI_consultor`.
    4) Si responde, se llenan campos; si no, consulta en DB (`persona_documentos` + `personas`).
    5) Modo manual permite edición completa y guarda/actualiza en `personas` y `persona_documentos`.
    6) Se actualiza el banner de verificación y se habilita la barra inferior.
- **“Sync”**
  - No se detectan flujos de sincronización ni lógica de colas offline en el repo.
- **“Filtros y búsqueda”**
  - Solo hay UI de ejemplo en `ejemplo_data_page.dart` (buscador y botón de filtros); no se observa lógica ni datos conectados.

## CIERRE
- **Top 10 archivos más críticos**
  1) `lib/main.dart`
  2) `lib/core/config/env_loader.dart`
  3) `lib/core/config/supabase_init.dart`
  4) `lib/paginas/formularios/registro_personas_pag.dart`
  5) `lib/paginas/organismos/registro_personas_org.dart`
  6) `lib/paginas/moleculas/seccion_doc_identidad_mol.dart`
  7) `lib/paginas/moleculas/seccion_info_personal_mol.dart`
  8) `lib/ui/esquema/esquema_app.dart`
  9) `lib/ui/esquemas/modelo/plantilla_ui.dart`
  10) `lib/ui/widgets/menu_lateral_widget.dart`
- **Riesgos/técnicos**
  - Fuerte acoplamiento entre UI y datos: `RegistroPersonasOrg` contiene lógica de negocio y acceso a Supabase.
  - Falta una capa de routing; añadir nuevas pantallas requiere cambiar el `home` o manejar `Navigator` manualmente.
  - Manejo de errores básico con `SnackBar`; no hay estados de error persistentes ni logging estructurado.
  - La mayor parte de la app son vistas de ejemplo sin navegación real, lo que dificulta entender flujos completos.
  - Estado local con `setState` puede escalar mal al agregar más pantallas o lógica asíncrona.
  - No hay tests automatizados documentados para el flujo principal.
