# ESTRUCTURA.md — Inventario del proyecto (versión actual)

> Regla: este documento se actualiza en CADA cambio de código.
> Formato: árbol por carpetas usando tabulación.
> En cada archivo se enumera su contenido (clases/funciones principales) y dependencias.

lib/
main.dart
- función main(): inicia la app
- clase MyApp: configura MaterialApp, tema y pantalla inicial
- depende de:
- ui/esquema/esquema_app.dart (EsquemaApp)
- ui/esquemas/modelo/plantilla_ui.dart (PlantillaUI)
- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)
- ui/widgets/encabezado/slots/* (EncabezadoMenu, EncabezadoTitulo)

	ui/
		esquema/
			esquema_app.dart
				- clase EsquemaApp: Scaffold base con 3 secciones (encabezado, contenido, pie)
				- clase _EsquemaAppState: calcula tamaños globales (barHeight, bottomInset)
				- build(): ensambla Scaffold usando secciones
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (PlantillaUI, EncabezadoUI, ContenidoUI, PieUI)
					- secciones/seccion_encabezado.dart (SeccionEncabezadoApp)
					- secciones/seccion_contenido.dart (SeccionContenidoApp)
					- secciones/seccion_pie.dart (SeccionPieApp)

		esquemas/
			modelo/
				plantilla_ui.dart
					- clase PlantillaUI: agrupa EncabezadoUI, ContenidoUI, PieUI
					- clase EncabezadoUI: define menú, título y acciones del encabezado
					- clase ContenidoUI: define acciones superiores, contenido principal y acciones flotantes
					- clase PieUI: define accesos directos y procesamiento (guardar/deshacer/enviar/salir)
					- depende de:
						- widgets/encabezado/* para render de EncabezadoUI (vía SeccionEncabezadoApp)
						- secciones/seccion_contenido.dart para render de ContenidoUI
						- secciones/seccion_pie.dart para render de PieUI

			tipos/
				esquema_data.dart
					- clase EsquemaData
					- construir(): genera PlantillaUI para pantallas tipo DATA
					- define:
						- encabezado completo (menú + título + acciones)
						- contenido con acciones superiores + principal + flotantes
						- pie con accesos directos
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_formulario.dart
					- clase EsquemaFormulario
					- construir(): genera PlantillaUI para pantallas tipo FORMULARIO
					- define:
						- encabezado simple (solo título)
						- contenido principal (formulario)
						- pie con botones de procesamiento (guardar/deshacer/enviar)
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_detalle.dart
					- clase EsquemaDetalle
					- construir(): genera PlantillaUI para pantallas tipo DETALLE
					- define:
						- encabezado con título + acciones (editar/eliminar)
						- contenido principal (formulario llenado / solo lectura)
						- pie con procesamiento simple (salir)
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_informe.dart
					- clase EsquemaInforme
					- construir(): genera PlantillaUI para pantallas tipo INFORME
					- define:
						- encabezado completo (menú + título + acciones)
						- contenido principal (dashboard/visualización)
						- pie con accesos directos
					- depende de:
						- modelo/plantilla_ui.dart

		secciones/
			seccion_encabezado.dart
				- clase SeccionEncabezadoApp: traduce EncabezadoUI a AppBar + Drawer
				- appBar(): construye AppBar usando widgets/encabezado/*
				- drawer(): retorna Drawer inyectado (MenuLateralWidget u otro)
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (EncabezadoUI)
					- widgets/encabezado/encabezado_app.dart (EncabezadoApp o EncabezadoWidget)

			seccion_contenido.dart
				- clase SeccionContenidoApp: traduce ContenidoUI al body
				- body(): arma acciones superiores + contenido principal + acciones flotantes
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (ContenidoUI)

			seccion_pie.dart
				- clase SeccionPieApp: traduce PieUI a bottomNavigationBar
				- bar(): decide qué botones renderizar (procesamiento tiene prioridad)
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (PieUI)

		widgets/
			encabezado/
				encabezado_app.dart
					- clase EncabezadoApp (recomendado renombrar a EncabezadoWidget)
					- implementa PreferredSizeWidget
					- build(): AppBar contenedor con 3 piezas:
						- menu (leading)
						- titulo (title)
						- acciones (actions)
					- depende de:
						- Flutter Material (AppBar)

				constructor/
					encabezado_constructor.dart
						- clase EncabezadoConstructor (o ConstructorEncabezado)
						- construir(): arma el EncabezadoApp a partir de widgets slot
						- asegura que el botón menú pueda usar Scaffold.of(context)
						- depende de:
							- encabezado_app.dart
							- slots/encabezado_menu.dart
							- slots/encabezado_titulo.dart
							- slots/encabezado_acciones.dart

				slots/
					encabezado_menu.dart
						- clase EncabezadoMenu: botón menú (abre Drawer)
						- build(): IconButton menú
						- depende de:
							- Scaffold.of(context).openDrawer()

					encabezado_titulo.dart
						- clase EncabezadoTitulo: widget de título (texto)
						- build(): Text(titulo)

					encabezado_acciones.dart
						- clase EncabezadoAcciones
						- construir(): retorna lista de widgets para AppBar.actions
						- (punto de control futuro para BD/config)

			contenido_widget.dart
				- clase ContenidoWidget
				- propósito: widget reutilizable para la sección CONTENIDO (body)
				- contiene:
					- acciones superiores (buscar/filtros/otros) [opcional]
					- contenido principal (tabla/formulario/dashboard) [requerido]
					- acciones flotantes (FAB/speed dial/otros) [opcional]
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (ContenidoUI)
					- Flutter Material (SafeArea, Stack, Column, Expanded)

			pie_widget.dart
				- clase PieWidget
				- propósito: widget reutilizable para la sección PIE (bottomNavigationBar)
				- reglas:
					- si hay botones de procesamiento -> renderiza procesamiento
					- si no hay procesamiento y hay accesos directos -> renderiza accesos directos
					- si no hay nada -> no renderiza (SizedBox.shrink)
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (PieUI)
					- Flutter Material (BottomAppBar, Row, Padding)

			menu_lateral_widget.dart
				- clase MenuLateralWidget: Drawer del menú lateral
				- contiene secciones:
					- cabecera fija (logo + TrazMAPE)
					- formularios (lista)
					- informes (lista)
					- funcionalidades (feedback/tema/idioma/etc.)
					- usuario fijo (nombre/rol + login/logout)
				- depende de:
					- Drawer, ListView, ListTile, SafeArea
					- (futuro) navegación a pantallas por PlantillaUI

docs/
ESTADO_ACTUAL_APP.md
- describe objetivo y reglas del estado actual de la app
- define separación: esquema / esquemas(tipos) / secciones / widgets

	REGLAS_CODEX.md
		- reglas obligatorias para Codex
		- prohibiciones (no romper estructura)
		- obligación de documentación por función/clase
		- obligación de actualizar ESTRUCTURA.md

	PROMPT_CODEX.md
		- prompt detallado para pedir a Codex corrección + documentación
		- objetivos técnicos y restricciones

	ESTRUCTURA.md
		- este archivo (inventario completo del proyecto)
