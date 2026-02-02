<!-- Documento: inventario del proyecto (versión actual). -->
# ESTRUCTURA.md — Inventario del proyecto (versión actual)

> Regla: este documento se actualiza en CADA cambio de código.
> Formato: árbol por carpetas usando tabulación.
> En cada archivo se enumera su contenido (clases/funciones principales) y dependencias.

lib/
	main.dart
		- función main(): inicia la app con BootstrapPag
		- clase MyApp: configura MaterialApp, tema y pantalla inicial
		- depende de:
			- bootstrap/bootstrap_pag.dart (BootstrapPag)

	bootstrap/
		bootstrap_pag.dart
			- clase BootstrapPag: menú de navegación a vistas ejemplo
			- build(): arma listado de opciones
			- depende de:
				- bootstrap/vistas/ejemplo_*_pag.dart
	
		vistas/
			ejemplo_data_pag.dart
				- clase EjemploDataPag: muestra plantilla DATA de ejemplo
				- build(): construye PlantillaUI con EsquemaData y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_data.dart (EsquemaData)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_menu.dart (EncabezadoMenu)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)
				- notas:
					- acciones superiores con buscador estilo appSheet
					- accesos directos inferiores con opciones appSheet (Personal/Seguridad/Turnos/Reportes/Contacto)

			ejemplo_formulario_pag.dart
				- clase EjemploFormularioPag: muestra plantilla FORMULARIO de ejemplo
				- build(): construye PlantillaUI con EsquemaFormulario y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_formulario.dart (EsquemaFormulario)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)

			ejemplo_detalle_pag.dart
				- clase EjemploDetallePag: muestra plantilla DETALLE de ejemplo
				- build(): construye PlantillaUI con EsquemaDetalle y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_detalle.dart (EsquemaDetalle)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)

			ejemplo_informe_pag.dart
				- clase EjemploInformePag: muestra plantilla INFORME de ejemplo
				- build(): construye PlantillaUI con EsquemaInforme y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_informe.dart (EsquemaInforme)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_menu.dart (EncabezadoMenu)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)
				- notas:
					- accesos directos inferiores con opciones appSheet (Personal/Seguridad/Turnos/Reportes/Contacto)

	paginas/
		organismos/
			.gitkeep
				- placeholder: carpeta base de organismos de UI
		moleculas/
			.gitkeep
				- placeholder: carpeta base de moleculas de UI
		atomos/
			.gitkeep
				- placeholder: carpeta base de atomos de UI

	ui/
		esquema/
			esquema_app.dart
				- clase EsquemaApp: Scaffold base con 3 secciones (encabezado, contenido, pie)
				- clase _EsquemaAppState: calcula tamaños globales (barHeight, bottomInset)
				- build(): ensambla Scaffold usando secciones
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (PlantillaUI, EncabezadoUI, ContenidoUI, PieUI)
					- secciones/seccion_encabezado.dart (SeccionEncabezadoWidget)
					- secciones/seccion_contenido.dart (SeccionContenidoWidget)
					- secciones/seccion_pie.dart (SeccionPieWidget)

		esquemas/
			modelo/
				plantilla_ui.dart
					- clase PlantillaUI: agrupa EncabezadoUI, ContenidoUI, PieUI
					- clase EncabezadoUI: define menú, título y acciones del encabezado
					- clase ContenidoUI: define acciones superiores, contenido principal y acciones flotantes
					- clase PieUI: define accesos directos y procesamiento
					- depende de:
						- widgets/encabezado/* para render de EncabezadoUI (vía SeccionEncabezadoWidget)
						- secciones/seccion_contenido.dart para render de ContenidoUI
						- secciones/seccion_pie.dart para render de PieUI

			tipos/
				esquema_data.dart
					- clase EsquemaData
					- construir(): genera PlantillaUI para pantallas tipo DATA
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_formulario.dart
					- clase EsquemaFormulario
					- construir(): genera PlantillaUI para pantallas tipo FORMULARIO
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_detalle.dart
					- clase EsquemaDetalle
					- construir(): genera PlantillaUI para pantallas tipo DETALLE
					- depende de:
						- modelo/plantilla_ui.dart

				esquema_informe.dart
					- clase EsquemaInforme
					- construir(): genera PlantillaUI para pantallas tipo INFORME
					- depende de:
						- modelo/plantilla_ui.dart

		secciones/
			seccion_encabezado.dart
				- clase SeccionEncabezadoWidget: traduce EncabezadoUI a AppBar + Drawer
				- appBar(): construye AppBar usando EncabezadoWidget
				- drawer(): retorna Drawer inyectado
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (EncabezadoUI)
					- widgets/encabezado/encabezado_widget.dart (EncabezadoWidget)

			seccion_contenido.dart
				- clase SeccionContenidoWidget: traduce ContenidoUI al body
				- body(): arma acciones superiores + contenido principal + acciones flotantes
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (ContenidoUI)
					- widgets/contenido_widget.dart (ContenidoWidget)

			seccion_pie.dart
				- clase SeccionPieWidget: traduce PieUI a bottomNavigationBar
				- bar(): decide qué botones renderizar (procesamiento > accesos directos)
				- depende de:
					- esquemas/modelo/plantilla_ui.dart (PieUI)
					- widgets/pie_widget.dart (PieWidget)

		widgets/
			encabezado/
				encabezado_widget.dart
					- clase EncabezadoWidget: AppBar base con menú/título/acciones
					- build(): renderiza AppBar
					- depende de:
						- Flutter Material (AppBar)

				constructor/
					encabezado_constructor.dart
						- clase ConstructorEncabezado
						- construir(): arma EncabezadoWidget a partir de widgets slot
						- depende de:
							- encabezado_widget.dart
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

			contenido_widget.dart
				- clase ContenidoWidget
				- propósito: widget reutilizable para la sección CONTENIDO (body)
				- contiene: acciones superiores, contenido principal, acciones flotantes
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

	ESTRUCTURA.md
		- este archivo (inventario completo del proyecto)

	LEIDO.md
		- constancia de lectura de documentación base
