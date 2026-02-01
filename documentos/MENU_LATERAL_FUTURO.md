# Menú lateral TrazMAPE - Pendientes / Evolución futura

## 1) Soporte de carpetas (colapsables) para Formularios e Informes
Objetivo: permitir que cada usuario organice formularios/informes en carpetas (ej. "Mina", "Planta") con sub-items.

### UI esperada
- Carpeta con ícono de folder y flecha desplegable.
- Al expandir: mostrar sub-items (Formularios/Informes).
- Mantener estado (expandido/colapsado) por usuario.

### Recomendación técnica
- Modelo de datos:
    - `MenuNode` con tipos: `folder`, `item`
    - Propiedades: `id`, `title`, `icon`, `children`, `route`, `permissions`, `order`
- Persistencia:
    - Guardar estructura por usuario en Supabase (tabla `menu_layout_user`)
    - Cache local para modo offline.

## 2) Permisos y roles
Objetivo: mostrar/ocultar formularios e informes según rol/sede/empresa.

- Agregar a cada item:
    - `requiredRoles`, `requiredPermissions`, `companyId`, `siteId`
- Filtrar en runtime antes de renderizar.

## 3) Navegación real (routes)
Objetivo: reemplazar SnackBars por navegación.

- Cada item debe tener:
    - `routeName` o `onTap` inyectado desde módulo/feature
- Integración sugerida:
    - `go_router` o `Navigator 2.0` con rutas por feature.

## 4) Búsqueda dentro del menú
Objetivo: Search bar que filtre formularios/informes en tiempo real.

- Filtrar por:
    - nombre
    - tags
    - ID
- Resultado:
    - lista plana con resaltado de coincidencias.

## 5) Favoritos / Accesos rápidos
Objetivo: que el usuario marque formularios/informes como favoritos.

- Sección opcional arriba:
    - "Favoritos"
- Persistencia por usuario.

## 6) Tema / Idioma / Feedback
Objetivo: que estos items cambien estado real:
- Tema: toggle (oscuro/claro)
- Idioma: selector (ES/EN/...)
- Feedback: abrir formulario/modal

## 7) Sección Usuario
Objetivo:
- Avatar real, estado online, rol, sede
- Acciones: perfil, cambiar clave, cerrar sesión, etc.

## 8) Accesibilidad y responsive
- Soporte de texto grande sin overflow.
- Ancho mínimo del Drawer y comportamiento en web (hover/scrollbar).
