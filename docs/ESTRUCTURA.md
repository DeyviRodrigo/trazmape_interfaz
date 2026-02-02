# ESTRUCTURA.md — Inventario del proyecto (versión actual)

> Regla: este documento se actualiza en CADA cambio de código.
> Formato: árbol por carpetas usando tabulación.
> En cada archivo se enumera su contenido (clases/funciones principales) y dependencias.

lib/
	main.dart
		- función main(): inicia la app con BootstrapWidget
		- clase MyApp: configura MaterialApp, tema y pantalla inicial
		- depende de:
			- bootstrap/bootstrap_page.dart (BootstrapWidget)
			- core/config/env_loader.dart (EnvLoader)
			- core/config/supabase_init.dart (SupabaseInit)

	core/
		config/
			env_keys.dart
				- clase EnvKeys: llaves de entorno requeridas
			env_loader.dart
				- clase EnvLoader: carga y valida variables .env
				- depende de:
					- core/config/env_keys.dart (EnvKeys)
					- flutter_dotenv (dotenv)
			supabase_init.dart
				- clase SupabaseInit: inicializa Supabase
				- depende de:
					- core/config/env_keys.dart (EnvKeys)
					- supabase_flutter (Supabase.initialize)
		dtos/
			persona_fila_data_dto.dart
				- clase PersonaFilaDataDto: DTO para filas de personas
				- factory PersonaFilaDataDto.desdeMapa(): mapea datos desde RPC
				- depende de:
					- datos Map<String, dynamic> de Supabase
		servicios/
			personas_data_srv.dart
				- clase PersonasDataSrv: servicio de listado DATA personas
				- listar(): consulta RPC personas_data_listar
				- depende de:
					- core/dtos/persona_fila_data_dto.dart (PersonaFilaDataDto)
					- supabase_flutter (Supabase.instance.client.rpc)

	bootstrap/
		bootstrap_page.dart
			- clase BootstrapWidget: redirige a DATA personas
			- build(): renderiza PersonasDataPag como vista inicial
			- depende de:
				- paginas/data/personas/personas_data_pag.dart (PersonasDataPag)
	
		vistas/
			ejemplo_data_widget.dart
				- clase EjemploDataWidget: muestra plantilla DATA de ejemplo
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

			ejemplo_formulario_widget.dart
				- clase EjemploFormularioWidget: muestra plantilla FORMULARIO de ejemplo
				- build(): construye PlantillaUI con EsquemaFormulario y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_formulario.dart (EsquemaFormulario)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)

			ejemplo_detalle_widget.dart
				- clase EjemploDetalleWidget: muestra plantilla DETALLE de ejemplo
				- build(): construye PlantillaUI con EsquemaDetalle y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_detalle.dart (EsquemaDetalle)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)

			ejemplo_informe_widget.dart
				- clase EjemploInformeWidget: muestra plantilla INFORME de ejemplo
				- build(): construye PlantillaUI con EsquemaInforme y EsquemaApp
				- depende de:
					- ui/esquemas/tipos/esquema_informe.dart (EsquemaInforme)
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/widgets/encabezado/slots/encabezado_menu.dart (EncabezadoMenu)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)
				- notas:
					- accesos directos inferiores con opciones appSheet (Personal/Seguridad/Turnos/Reportes/Contacto)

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

	paginas/
		data/
			personas/
				personas_data_pag.dart
					- clase PersonasDataPag: pantalla DATA de personas
					- build(): arma PlantillaUI con EsquemaData y PersonasDataOrg
					- depende de:
						- ui/esquema/esquema_app.dart (EsquemaApp)
						- ui/esquemas/tipos/esquema_data.dart (EsquemaData)
						- ui/widgets/encabezado/slots/encabezado_menu.dart (EncabezadoMenu)
						- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
						- ui/widgets/menu_lateral_widget.dart (MenuLateralWidget)
						- paginas/data/personas/organismos/personas_data_org.dart (PersonasDataOrg)
				organismos/
					personas_data_org.dart
						- clase PersonasDataOrg: organismo de estado del listado
						- clase PersonasDataOrgState: maneja carga, búsqueda y navegación
						- accionesSuperiores(): arma buscador + filtros
						- contenidoPrincipal(): muestra loading/error/tabla
						- accionesFlotantes(): FAB de agregar
						- depende de:
							- core/servicios/personas_data_srv.dart (PersonasDataSrv)
							- core/dtos/persona_fila_data_dto.dart (PersonaFilaDataDto)
							- paginas/data/personas/moleculas/acciones_superiores_personas_data_mol.dart (AccionesSuperioresPersonasDataMol)
							- paginas/data/personas/moleculas/tabla_personas_data_mol.dart (TablaPersonasDataMol)
							- paginas/data/personas/moleculas/contenedor_fabs_mol.dart (ContenedorFabsMol)
							- paginas/global/atomos/fab_agregar_atom.dart (FabAgregarAtom)
							- paginas/formularios/registro_personas_pag.dart (RegistroPersonasPag)
				moleculas/
					acciones_superiores_personas_data_mol.dart
						- clase AccionesSuperioresPersonasDataMol: buscador + filtro
						- depende de:
							- paginas/global/atomos/campo_busqueda_atom.dart (CampoBusquedaAtom)
							- paginas/global/atomos/boton_filtro_atom.dart (BotonFiltroAtom)
					tabla_personas_data_mol.dart
						- clase TablaPersonasDataMol: tabla/lista de personas
						- depende de:
							- core/dtos/persona_fila_data_dto.dart (PersonaFilaDataDto)
					contenedor_fabs_mol.dart
						- clase ContenedorFabsMol: contenedor de FABs
						- depende de:
							- widgets FAB inyectados

		formularios/
			registro_personas_pag.dart
				- clase RegistroPersonasPag: pantalla principal del formulario Registro de personas
				- build(): arma PlantillaUI con encabezado, contenido y pie
				- depende de:
					- ui/esquema/esquema_app.dart (EsquemaApp)
					- ui/esquemas/modelo/plantilla_ui.dart (PlantillaUI, EncabezadoUI, ContenidoUI, PieUI)
					- ui/widgets/encabezado/slots/encabezado_titulo.dart (EncabezadoTitulo)
					- paginas/organismos/registro_personas_org.dart (RegistroPersonasOrg)
					- paginas/moleculas/barra_acciones_pie_mol.dart (BarraAccionesPieMol)

		organismos/
			registro_personas_org.dart
				- clase RegistroPersonasOrg: lógica y estado del formulario
				- clase RegistroPersonasBarraEstado: estado de barra inferior
				- _cargarPaises(): carga países activos y fija Perú por defecto
				- _cargarDocumentos(): carga documentos por país y globales
				- _cargarFormatosDocumento(): obtiene formatos de documento
				- _validarDocumento(): valida documento y consume RPC
				- _cargarDatosPersonaDesdeDb(): carga datos desde persona_documentos
				- _obtenerIdPersonaPorDocumento(): obtiene id_persona por documento
				- _labelGeneroDesdeCodigo(): convierte código de género en label para UI
				- _guardar(): guarda datos editables según modo
				- depende de:
					- paginas/moleculas/seccion_doc_identidad_mol.dart (SeccionDocIdentidadMol)
					- paginas/moleculas/seccion_info_personal_mol.dart (SeccionInfoPersonalMol)
					- paginas/moleculas/banner_verificacion_mol.dart (BannerVerificacionMol)
					- supabase_flutter (Supabase.instance.client.rpc)

		moleculas/
			seccion_doc_identidad_mol.dart
				- clase SeccionDocIdentidadMol: campos iniciales de documento + acciones
				- depende de:
					- paginas/atomos/tarjeta_seccion_atom.dart (TarjetaSeccionAtom)
					- paginas/atomos/campo_seleccion_atom.dart (CampoSeleccionAtom)
					- paginas/atomos/campo_texto_atom.dart (CampoTextoAtom)
					- paginas/atomos/boton_primario_atom.dart (BotonPrimarioAtom)
					- paginas/atomos/enlace_texto_atom.dart (EnlaceTextoAtom)

			seccion_info_personal_mol.dart
				- clase SeccionInfoPersonalMol: campos de información personal
				- depende de:
					- paginas/atomos/tarjeta_seccion_atom.dart (TarjetaSeccionAtom)
					- paginas/atomos/campo_texto_atom.dart (CampoTextoAtom)
					- paginas/atomos/campo_fecha_atom.dart (CampoFechaAtom)
					- paginas/atomos/campo_seleccion_atom.dart (CampoSeleccionAtom)

			banner_verificacion_mol.dart
				- clase BannerVerificacionMol: banner de verificación
				- enum BannerVerificacionEstado: estados del banner

			barra_acciones_pie_mol.dart
				- clase BarraAccionesPieMol: barra inferior con cancelar/guardar
				- depende de:
					- paginas/atomos/boton_primario_atom.dart (BotonPrimarioAtom)
					- paginas/atomos/boton_secundario_atom.dart (BotonSecundarioAtom)

		atomos/
			tarjeta_seccion_atom.dart
				- clase TarjetaSeccionAtom: contenedor con título e ícono
			campo_texto_atom.dart
				- clase CampoTextoAtom: input de texto estilizado
			campo_seleccion_atom.dart
				- clase CampoSeleccionAtom: selector desplegable
			campo_fecha_atom.dart
				- clase CampoFechaAtom: selector de fecha
			boton_primario_atom.dart
				- clase BotonPrimarioAtom: botón principal
			boton_secundario_atom.dart
				- clase BotonSecundarioAtom: botón secundario
			enlace_texto_atom.dart
				- clase EnlaceTextoAtom: enlace de texto
		global/
			atomos/
				campo_busqueda_atom.dart
					- clase CampoBusquedaAtom: input de búsqueda reutilizable
				boton_filtro_atom.dart
					- clase BotonFiltroAtom: botón de filtros
				fab_agregar_atom.dart
					- clase FabAgregarAtom: FAB de agregar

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

supabase/
	migrations/
		20250310120000_personas_data_listar.sql
			- migración SQL: crea RPC personas_data_listar
	sql/
		personas_manual_verificacion.sql
			- script SQL: agrega campos de verificación manual en persona_documentos
