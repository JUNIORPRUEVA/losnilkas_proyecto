    # 📚 MANUAL COMPLETO - Sistema LOS NILKAS POS

    **Última actualización:** Diciembre 2024  
    **Versión:** 1.0.0  
    **Estado:** ✅ Listo para Producción

    ---

    ## 📖 TABLA DE CONTENIDOS

    1. [Introducción General](#introducción-general)
    2. [Características Principales](#características-principales)
    3. [Módulos del Sistema](#módulos-del-sistema)
    4. [Guía de Uso por Módulo](#guía-de-uso-por-módulo)
    5. [Sistema de Temas](#sistema-de-temas)
    6. [Cotizaciones - Guía Completa](#cotizaciones---guía-completa)
    7. [Tickets Térmicos](#tickets-térmicos)
    8. [Instalación y Configuración](#instalación-y-configuración)
    9. [Tips y Troubleshooting](#tips-y-troubleshooting)

    ---

    ## 🎯 INTRODUCCIÓN GENERAL

    ### ¿Qué es LOS NILKAS POS?

    LOS NILKAS POS es un **Sistema de Punto de Venta (POS) Desktop** desarrollado en **Flutter** para Windows. Está diseñado para pequeños y medianos negocios que necesitan:

    - ✅ Gestión completa de ventas
    - ✅ Control de inventario de productos
    - ✅ Sistema de cotizaciones profesionales
    - ✅ Generación de tickets térmicos
    - ✅ Gestión de clientes
    - ✅ Gestión de empeños
    - ✅ Gestión de servicios
    - ✅ Reportes y estadísticas

    ### Tecnología

    - **Lenguaje:** Dart 3.10+
    - **Framework:** Flutter
    - **Plataforma:** Windows Desktop
    - **Base de Datos:** SQLite (sqflite + sqflite_common_ffi)
    - **State Management:** Riverpod 2.6+
    - **Router:** go_router 14.6+
    - **UI:** Material 3 Dark Theme personalizado

    ---

    ## ✨ CARACTERÍSTICAS PRINCIPALES

    ### 1. **Interfaz Profesional y Elegante**
    - Material 3 Dark Theme
    - Tema colores: Teal + Gold (personalizable)
    - Layout responsivo con Sidebar, Topbar y Footer
    - Iconografía clara y moderna

    ### 2. **Base de Datos Local Persistente**
    - SQLite integrado
    - Datos almacenados localmente (sin conexión a internet)
    - Respaldo de datos
    - Todas las operaciones guardan automáticamente

    ### 3. **Navegación Fluida**
    - ShellRoute con layout reutilizable
    - Transiciones suaves entre pantallas
    - Deep linking compatible
    - Breadcrumb automático

    ### 4. **State Management Robusto**
    - Riverpod para estado global
    - Providers reactivos
    - Caché automático
    - Notifiers para estado local

    ### 5. **Gestión de Sesiones**
    - Login y logout
    - Persistencia de usuario
    - SharedPreferences para datos de sesión
    - Seguridad básica incorporada

    ### 6. **Sistema de Temas Dinámicos**
    - 3 temas predefinidos profesionales
    - Cambio en tiempo real sin reiniciar
    - Persistencia de preferencias
    - Totalmente personalizable

    ### 7. **PDF Dinámicos**
    - Generación de PDFs profesionales
    - Cotizaciones con datos de negocio
    - Impresión directa o vista previa
    - Datos actualizables en tiempo real

    ### 8. **Tickets Térmicos Elegantes**
    - Formato optimizado para impresoras térmicas
    - Alineación configurable
    - Estructura profesional
    - Rediseño limpio y moderno

    ---

    ## 🏗️ MÓDULOS DEL SISTEMA

    ### 📊 Módulo de Ventas
    **Ubicación:** `lib/features/sales/`

    **Funcionalidades:**
    - Crear nuevas ventas
    - Editar ventas existentes
    - Eliminar ventas
    - Ver historial de ventas
    - Generar tickets térmicos
    - Calcular totales automáticos
    - Agregar múltiples productos

    **Pantallas:**
    - `sales_page.dart` - Lista de ventas
    - `sale_form_page.dart` - Crear/editar venta
    - Widgets especializados para cada sección

    ---

    ### 📝 Módulo de Cotizaciones
    **Ubicación:** `lib/features/sales/ui/quotes_page.dart`

    **Funcionalidades:**
    - ✅ Crear cotizaciones sin confirmar
    - ✅ Editar cotizaciones existentes
    - ✅ Duplicar cotizaciones completas
    - ✅ Eliminar cotizaciones
    - ✅ Convertir cotización a venta/ticket
    - ✅ Generar PDF profesional dinámico
    - ✅ Previsualizar antes de imprimir
    - ✅ Validaciones automáticas

    **Características Especiales:**
    - PDFs dinámicos: datos de empresa se actualizan automáticamente
    - Tabla sin códigos: PDF limpio y profesional
    - Validaciones inteligentes con advertencias
    - Cambio de estado de cotizaciones: Borrador → Convertida

    **Estados de Cotización:**
    - **DRAFT**: Cotización nueva sin confirmar
    - **CONVERTED**: Convertida a venta o ticket
    - **DELETED**: Eliminada (soft delete)

    ---

    ### 👥 Módulo de Clientes
    **Ubicación:** `lib/features/clients/`

    **Funcionalidades:**
    - Crear nuevos clientes
    - Editar información de clientes
    - Eliminar clientes
    - Ver lista completa de clientes
    - Buscar clientes por nombre, teléfono o RNC
    - Asociar clientes a ventas/cotizaciones

    **Información Guardada:**
    - Nombre completo
    - Teléfono
    - RNC (Número de Registro Nacional)
    - Dirección
    - Email (opcional)

    ---

    ### 📦 Módulo de Productos
    **Ubicación:** `lib/features/products/`

    **Funcionalidades:**
    - Agregar nuevos productos
    - Editar producto (nombre, código, precio)
    - Eliminar productos
    - Ver inventario completo
    - Control de stock
    - Códigos únicos por producto

    **Información Guardada:**
    - Código único del producto
    - Descripción/Nombre
    - Precio unitario
    - Stock actual
    - Categoría (opcional)

    ---

    ### 💍 Módulo de Empeños (Pawn)
    **Ubicación:** `lib/features/pawn/`

    **Funcionalidades:**
    - Registrar nuevos empeños
    - Buscar empeños por cliente
    - Marcar como retirado
    - Marcar como vencido
    - Calcular intereses
    - Ver historial de empeños

    **Datos Guardados:**
    - Cliente asociado
    - Descripción del artículo
    - Monto prestado
    - Tasa de interés
    - Fecha de vencimiento
    - Estado (activo/retirado/vencido)

    ---

    ### 🔧 Módulo de Servicios
    **Ubicación:** `lib/features/services/`

    **Funcionalidades:**
    - Registrar servicios prestados
    - Crear orden de servicio
    - Marcar como completado
    - Calcular costo del servicio
    - Generar recibo de servicio

    **Información Guardada:**
    - Tipo de servicio
    - Descripción
    - Cliente
    - Monto cobrado
    - Fecha de realización
    - Estado (pendiente/completado)

    ---

    ### ⚙️ Módulo de Configuración
    **Ubicación:** `lib/features/settings/`

    **Funcionalidades:**
    - Cambiar tema de color (3 opciones)
    - Configurar datos del negocio
    - Cambiar información de la empresa
    - Cerrar sesión
    - Gestionar preferencias

    **Opciones de Configuración:**
    - Nombre de empresa
    - Teléfono del negocio
    - RNC del negocio
    - Dirección del negocio
    - Tema de color activo
    - Información bancaria (opcional)

    ---

    ## 📘 GUÍA DE USO POR MÓDULO

    ### 🎯 VENTAS - Paso a Paso

    #### **1. Crear Nueva Venta**

    ```
    Menu Principal → Ventas → Botón "+ Nueva Venta"
    ```

    **Pasos:**
    1. Seleccionar cliente (dropdown o buscar)
    2. Agregar productos:
    - Buscar producto en inventario
    - Seleccionar cantidad
    - Presionar "Agregar a Carrito"
    3. Revisar detalles:
    - Subtotal se calcula automáticamente
    - Revisar cantidad de artículos
    4. Métodos de pago:
    - Efectivo
    - Tarjeta
    - Cheque
    - Otro
    5. Notas adicionales (opcional)
    6. **GUARDAR VENTA** → Se genera ticket automáticamente
    7. Imprimir ticket en impresora térmica

    **Validaciones:**
    - ❌ No permite vender sin cliente seleccionado
    - ❌ No permite vender sin productos
    - ❌ No permite cantidad 0 o negativa
    - ⚠️ Advierte si hay bajo stock

    ---

    #### **2. Ver Historial de Ventas**

    ```
    Menu Principal → Ventas
    ```

    **Pantalla Muestra:**
    - Lista de todas las ventas registradas
    - Fecha y hora de cada venta
    - Cliente asociado
    - Total de la venta
    - Cantidad de productos
    - Estado de la venta

    **Acciones Disponibles:**
    - 👁️ Ver detalles de la venta
    - 🖨️ Reimprimir ticket
    - ❌ Cancelar/Anular venta
    - 📄 Exportar a PDF (futuro)

    ---

    #### **3. Editar Venta Existente**

    ```
    Ventas → Seleccionar venta → Editar
    ```

    **Puedes Modificar:**
    - Cliente (si aún no se imprimió)
    - Cantidad de productos
    - Remover productos
    - Método de pago
    - Notas

    **Limitaciones:**
    - No puedes cambiar una venta ya finalizad
    - Cambios se guardan automáticamente

    ---

    ### 📝 COTIZACIONES - Guía Completa

    #### **¿Qué es una Cotización?**

    Una **cotización** es una propuesta de venta que el cliente puede aceptar o rechazar ANTES de finalizar. Es útil para:
    - Presupuestos a clientes
    - Ventas que requieren aprobación
    - Proyectos especiales
    - Enviar por email o WhatsApp

    #### **1. Crear Nueva Cotización**

    ```
    Menu Principal → Cotizaciones → Botón "+ Nueva Cotización"
    ```

    **Pasos:**

    1. **Seleccionar Cliente**
    - Buscar en lista de clientes
    - O crear cliente nuevo

    2. **Agregar Productos**
    - Buscar producto en inventario
    - Especificar cantidad
    - El precio se completa automáticamente
    - Agregar a lista de cotización

    3. **Revisar Detalles**
    - Subtotal se calcula automático
    - Ver total con impuestos
    - Verificar descuentos

    4. **Guardar Cotización**
    - Se guarda como BORRADOR
    - Puedes editarla después
    - Estado: DRAFT (no confirmada)

    5. **Opciones Posteriores**
    - Ver PDF profesional
    - Duplicar esta cotización
    - Convertir a venta/ticket
    - Eliminar

    ---

    #### **2. Generar PDF Profesional**

    **Características del PDF:**
    - ✅ Dinámico: Usa datos de BusinessSettings
    - ✅ Limpio: Sin códigos de producto innecesarios
    - ✅ Profesional: Tabla bien formateada
    - ✅ Datos actualizados: Cambios en configuración se reflejan

    **Contenido del PDF:**
    ```
    ═══════════════════════════════════════════
            NOMBRE DE EMPRESA
    ═══════════════════════════════════════════
    COTIZACIÓN #123456
    Fecha: 15/12/2024

    Cliente: Juan Pérez
    Teléfono: 829-123-4567
    RNC: 123-456789-0

    ───────────────────────────────────────────
    DESCRIPCIÓN         CANT    PRECIO    TOTAL
    ───────────────────────────────────────────
    Producto A            2     100.00    200.00
    Producto B            1     250.00    250.00
    ───────────────────────────────────────────
    Subtotal                             450.00
    ITBIS (18%)                           81.00
    ───────────────────────────────────────────
    TOTAL                                531.00
    ═══════════════════════════════════════════
    ```

    **Cómo Ver PDF:**
    ```
    Cotizaciones → Seleccionar cotización → "Ver PDF"
    ```

    ---

    #### **3. Duplicar Cotización**

    ```
    Cotizaciones → Cotización → "Duplicar"
    ```

    **Qué Sucede:**
    - Crea copia exacta de la cotización
    - Nueva cotización está en estado DRAFT
    - Mismos productos y cantidades
    - Mismo cliente
    - Se puede editar independientemente

    **Advertencias:**
    - ⚠️ Si hay productos con precio $0, muestra advertencia
    - ⚠️ Pide confirmación antes de duplicar

    ---

    #### **4. Convertir a Venta o Ticket**

    ```
    Cotizaciones → Cotización → "A Venta" o "A Ticket"
    ```

    **A Venta:**
    - Convierte cotización a venta registrada
    - Marca estado como CONVERTED
    - Genera ticket automático
    - Se descuenta del inventario

    **A Ticket:**
    - Genera ticket sin crear venta
    - Útil para cotizaciones que son solo informativas
    - Marca como CONVERTED

    **Validaciones:**
    - ❌ No permite convertir cotización vacía (sin productos)
    - ❌ No permite convertir 2 veces la misma cotización
    - ⚠️ Advierte si hay bajo stock

    ---

    #### **5. Eliminar Cotización**

    ```
    Cotizaciones → Cotización → "Eliminar"
    ```

    **Qué Sucede:**
    - Marca como DELETED (soft delete)
    - No se pierde el historial
    - Se puede recuperar si es necesario

    **Advertencias:**
    - ⚠️ Si ya fue convertida a venta, muestra advertencia:
    - "Esta cotización ya fue convertida a venta"
    - "Eliminar aquí solo elimina el registro de cotización"
    - "La venta registrada NO se elimina"

    **Confirmación:**
    - Pide confirmación antes de eliminar
    - Botón rojo para confirmar acción importante

    ---

    #### **6. Validaciones Inteligentes**

    **Duplicar Cotización:**
    ```
    ✓ Verifica que hay al menos 1 producto
    ✓ Advierte si hay productos con precio $0
    ✓ Permite continuar o abortar
    ```

    **Convertir a Venta:**
    ```
    ✓ Impide convertir la misma cotización 2 veces
    ✓ Verifica que hay productos
    ✓ Verifica que hay stock disponible
    ✓ Muestra error claro si falla
    ```

    **Eliminar Cotización:**
    ```
    ✓ Pide confirmación normal
    ✓ Advierte especialmente si fue convertida
    ✓ Aclara que solo elimina registro, no la venta
    ```

    ---

    ### 🎨 SISTEMA DE TEMAS - Guía Completa

    #### **¿Cómo Cambiar el Tema?**

    ```
    Menu Principal → Configuración → Seleccionar Tema
    ```

    #### **Los 3 Temas Disponibles**

    **1. 🟢 TEMA ORIGINAL (Teal + Gold)**
    - **Color Primario:** Teal oscuro
    - **Color Secundario:** Dorado
    - **Uso:** Profesional, corporativo, muy elegante
    - **Ideal Para:** Negocios formales, oficinas

    **Características:**
    - Botones teal con texto blanco
    - AppBar teal oscuro
    - Fondo gris muy claro
    - Acentos dorados

    ---

    **2. 🔵 TEMA AZUL / BLANCO / NEGRO**
    - **Color Primario:** Azul profesional
    - **Color Secundario:** Turquesa/Cian
    - **Uso:** Moderno, minimalista, limpio
    - **Ideal Para:** Negocios tech, startups, tiendas online

    **Características:**
    - Botones azul claro con texto oscuro
    - AppBar azul muy oscuro
    - Fondo blanco/gris muy claro
    - Iconografía turquesa

    ---

    **3. 🟣 TEMA PROFESIONAL POS (Verde + Amarillo)**
    - **Color Primario:** Verde oscuro corporativo
    - **Color Secundario:** Amarillo suave
    - **Uso:** Optimizado para punto de venta
    - **Ideal Para:** Supermercados, tiendas, almacenes

    **Características:**
    - Botones grandes y verdes
    - AppBar verde oscuro
    - Fondo claro para contraste
    - Amarillo suave para destacados

    ---

    #### **Cambio Automático**
    - El tema se guarda automáticamente
    - Se mantiene incluso después de cerrar la app
    - Se aplicada a TODA la interfaz:
    - AppBar
    - Botones
    - Iconos
    - Campos de texto
    - Colores de fondo

    ---

    ### 👥 CLIENTES - Guía Rápida

    #### **Crear Cliente Nuevo**

    ```
    Menu Principal → Clientes → "+ Nuevo Cliente"
    ```

    **Datos Requeridos:**
    - **Nombre Completo** (obligatorio)
    - **Teléfono** (obligatorio)
    - **RNC** (obligatorio)

    **Datos Opcionales:**
    - Dirección
    - Email
    - Notas especiales

    **Ejemplo:**
    ```
    Nombre: Juan Pérez García
    Teléfono: 829-123-4567
    RNC: 123-456789-0
    Dirección: Avenida Principal #123, Santo Domingo
    Email: juan.perez@email.com
    ```

    ---

    #### **Buscar Cliente**

    ```
    Clientes → Campo de búsqueda (arriba de lista)
    ```

    **Busca Por:**
    - Nombre completo o parcial
    - Número de teléfono
    - RNC
    - Dirección

    **Ejemplo:**
    - Escribe "Juan" → aparecen todos los Juanes
    - Escribe "829-123" → aparecen clientes con ese teléfono
    - Escribe "123-456" → aparecen clientes con ese RNC

    ---

    #### **Editar Cliente**

    ```
    Clientes → Seleccionar cliente → Editar
    ```

    **Puedes Cambiar:**
    - Nombre
    - Teléfono
    - RNC
    - Dirección
    - Email

    **Nota:** Los cambios se guardan automáticamente

    ---

    ### 📦 PRODUCTOS - Guía Rápida

    #### **Agregar Nuevo Producto**

    ```
    Menu Principal → Productos → "+ Nuevo Producto"
    ```

    **Datos Requeridos:**
    - **Código Único** (ej: PROD-001, SKU-100)
    - **Descripción/Nombre** (ej: Coca Cola 2L)
    - **Precio Unitario** (ej: 150.00)

    **Datos Opcionales:**
    - Stock inicial
    - Categoría
    - Proveedor
    - Código de barras

    **Ejemplo:**
    ```
    Código: COCA-2L
    Descripción: Coca Cola 2 Litros
    Precio: 150.00
    Stock: 50 unidades
    Categoría: Bebidas
    ```

    ---

    #### **Editar Producto**

    ```
    Productos → Seleccionar producto → Editar
    ```

    **Puedes Cambiar:**
    - Descripción
    - Precio
    - Stock
    - Categoría

    **No Puedes Cambiar:**
    - Código (identificador único)

    ---

    #### **Control de Inventario**

    **Ver Stock Actual:**
    ```
    Productos → Cada producto muestra stock actual
    ```

    **Bajo Stock:**
    - ⚠️ Los productos con stock bajo se destacan en rojo
    - ⚠️ Al crear venta, advierte si hay bajo stock

    ---

    ### 🔧 CONFIGURACIÓN - Datos del Negocio

    #### **Acceder a Configuración**

    ```
    Menu Principal → Configuración
    ```

    #### **Datos de Empresa (Business Settings)**

    **Qué Puedes Configurar:**
    - Nombre de la empresa
    - Teléfono de contacto
    - RNC (Número de Registro Nacional)
    - Dirección principal
    - Email empresarial
    - Logo (futuro)

    **Por Qué es Importante:**
    - Se usa en PDFs de cotizaciones
    - Se imprime en tickets térmicos
    - Se envía en reportes
    - Los cambios se reflejan automáticamente

    **Ejemplo:**
    ```
    Nombre: LA FRUTERÍA DEL BARRIO SRL
    Teléfono: 809-987-6543
    RNC: 987-654321-0
    Dirección: Calle Duarte #456, La Vega
    Email: info@lafruteria.com
    ```

    ---

    ## 🖨️ TICKETS TÉRMICOS

    ### **¿Qué es un Ticket Térmico?**

    Un **ticket** es el recibo que se imprime después de cada venta. Se imprime en **impresoras térmicas** (impresoras de recibos).

    ### **Características del Nuevo Diseño**

    ✅ **Profesional y Elegante**
    - Sin decoraciones innecesarias
    - Limpio y fácil de leer
    - Alineación perfecta

    ✅ **Optimizado para Impresoras Térmicas**
    - Imprime rápido
    - Usa 80mm de ancho (estándar)
    - Caracteres monoespaciados

    ✅ **Estructura Configurable**
    - Alineación del encabezado (izquierda, centro, derecha)
    - Alineación de detalles
    - Alineación de totales

    ### **Estructura del Ticket**

    ```
    ═══════════════════════════════════════════════════
                NOMBRE DE EMPRESA                   [CONFIGURADO]
    ═══════════════════════════════════════════════════
    TICKET #123456
    Fecha: 15/12/2024 - Hora: 14:32:15

    Cliente: Juan Pérez García
    Teléfono: 829-123-4567

    ──────────────────────────────────────────────────

    DETALLES DE COMPRA

    ──────────────────────────────────────────────────
    CANT  DESCRIPCIÓN           PRECIO   SUBTOTAL
    ──────────────────────────────────────────────────
    2   Coca Cola 2L         150.00   300.00
    1   Galletas Premium     120.00   120.00
    3   Agua 500ml            35.00   105.00
    ──────────────────────────────────────────────────

    SUBTOTAL                             525.00
    IMPUESTO (ITBIS 18%)                 94.50
    DESCUENTO                             0.00

    ──────────────────────────────────────────────────
    TOTAL A PAGAR                       619.50
    ──────────────────────────────────────────────────

    Método de Pago: EFECTIVO

    Gracias por su compra!
    ¡Vuelva pronto!

    ═════════════════════════════════════════════════
    ```

    ### **Personalización del Ticket**

    **Desde la Configuración Puedes Cambiar:**
    - Nombre de la empresa
    - Mensaje de pie (footer)
    - Alineación del encabezado
    - Alineación de detalles
    - Alineación de totales

    **El Sistema Recuerda los Cambios:**
    - Todos los cambios se guardan
    - Próximas impresiones usan la configuración nueva
    - Puedes volver a valores por defecto

    ---

    ## 🚀 INSTALACIÓN Y CONFIGURACIÓN

    ### **Requisitos Previos**

    - **Windows 10 o Superior**
    - **Flutter 3.10+** instalado
    - **Dart 3.10+**
    - **Git** (para descargar el proyecto)

    ### **Paso 1: Descargar e Instalar Flutter**

    ```bash
    # Descargar Flutter desde:
    # https://flutter.dev/docs/get-started/install/windows

    # Verificar instalación
    flutter --version
    ```

    ### **Paso 2: Clonar o Descargar el Proyecto**

    ```bash
    # Opción A: Clonar desde Git
    git clone [URL_DEL_REPOSITORIO]
    cd nilkas

    # Opción B: Descargar ZIP
    # Descargar archivo ZIP y extraer en carpeta deseada
    ```

    ### **Paso 3: Instalar Dependencias**

    ```bash
    # Descargar todas las dependencias del proyecto
    flutter pub get

    # Opcional: Obtener dependencias específicas para desktop
    flutter pub get
    ```

    ### **Paso 4: Ejecutar la Aplicación**

    ```bash
    # En desarrollo (con hot reload)
    flutter run -d windows

    # Modo release (optimizado)
    flutter run -d windows --release

    # Modo profile (rendimiento)
    flutter run -d windows --profile
    ```

    ### **Paso 5: Compilar Ejecutable (Opcional)**

    ```bash
    # Crear archivo .exe instalable
    flutter build windows --release

    # El archivo estará en:
    # build/windows/runner/Release/nilkas.exe
    ```

    ### **Paso 6: Configuración Inicial**

    1. **Primera ejecución:**
    - Aceptar términos de servicio
    - Crear usuario administrativo
    - Configurar datos de la empresa

    2. **Datos de Empresa:**
    - Nombre del negocio
    - Teléfono
    - RNC
    - Dirección
    - Logo (opcional)

    3. **Agregar Primeros Productos:**
    - Menu → Productos → Nuevo Producto
    - Ingresar información
    - Guardar

    4. **Agregar Primeros Clientes:**
    - Menu → Clientes → Nuevo Cliente
    - Ingresar información
    - Guardar

    ---

    ## 💡 TIPS Y TROUBLESHOOTING

    ### **Problema: Pantalla Negra después de Duplicar/Eliminar Cotización**

    **Solución:**
    - Este problema ha sido corregido en la versión actual
    - Si persiste: Reinicia la aplicación
    - Verifica que tu código esté actualizado

    ### **Problema: PDF no muestra datos de empresa**

    **Verificar:**
    1. Abre Configuración
    2. Verifica que los datos de empresa estén completos
    3. Guarda cambios
    4. Intenta generar PDF nuevamente

    **Nota:** Los PDFs leen datos en TIEMPO REAL de BusinessSettings. Si cambias nombre en configuración, siguiente PDF mostrará nombre nuevo.

    ---

    ### **Problema: Impresora térmica no imprime**

    **Pasos:**
    1. **Verificar impresora:**
    ```
    Configuración Windows → Dispositivos → Impresoras
    Verifica que impresora está conectada y disponible
    ```

    2. **Probar impresión:**
    - Ve a una venta o cotización
    - Presiona "Imprimir"
    - Selecciona tu impresora térmica

    3. **Configurar como predeterminada:**
    - Configuración Windows → Impresoras
    - Click derecho en tu impresora → "Establecer como predeterminada"

    4. **Drivers:**
    - Asegúrate de tener drivers actualizados para tu impresora
    - Descarga desde sitio del fabricante

    ---

    ### **Problema: Base de datos corrupta**

    **Señales:**
    - Datos no se guardan
    - Mensajes de error SQL
    - App se cuelga al crear registros

    **Solución:**
    1. **Opción 1 (Recomendado):** Respalda datos y reinstala
    ```bash
    flutter clean
    flutter pub get
    flutter run -d windows
    ```

    2. **Opción 2:** Borrar BD y comenzar de nuevo
    - Cierra la app
    - Busca archivo `.nilkas_db` en `%APPDATA%`
    - Elimina archivo
    - Abre app nuevamente (crea BD nueva)

    ---

    ### **Problema: Muy lenta la aplicación**

    **Pasos para optimizar:**

    1. **Usar modo Release:**
    ```bash
    flutter run -d windows --release
    ```

    2. **Limpiar caché:**
    ```bash
    flutter clean
    flutter pub get
    flutter run -d windows --release
    ```

    3. **Reducir cantidad de datos:**
    - Archiva cotizaciones antiguas
    - Elimina clientes duplicados
    - Limpia producto obsoletos

    ---

    ### **Problema: No puedo cambiar tema**

    **Verificar:**
    1. Ve a Configuración
    2. Asegúrate de que panel de tema esté visible
    3. Presiona en uno de los 3 temas disponibles
    4. Espera confirmación visual
    5. El tema debería cambiar automáticamente

    **Si No Funciona:**
    - Cierra y abre app nuevamente
    - Verifica que SharedPreferences está habilitado
    - Intenta cambiar a tema diferente

    ---

    ### **Problema: Cotización no se convierte a venta**

    **Verificar:**
    - ❌ Cotización está vacía (sin productos) → Agrega productos
    - ❌ Ya fue convertida → Consulta en Ventas
    - ❌ No hay cliente seleccionado → Selecciona o crea cliente

    **Mensaje de Error Específico:**
    - **"Esta cotización ya fue convertida"** → Normal, fue convertida exitosamente
    - **"No hay productos"** → Agrega al menos 1 producto
    - **"Bajo stock"** → Verifica inventario, reduce cantidad

    ---

    ### **Problema: PDF no se abre**

    **Pasos:**
    1. Verifica que tienes un lector PDF instalado (Adobe Reader, etc.)
    2. Verifica que tienes espacio en disco
    3. Intenta nuevamente
    4. Si persiste, intenta:
    ```bash
    flutter clean
    flutter pub get
    flutter run -d windows
    ```

    ---

    ### **Preguntas Frecuentes**

    **¿Los datos se sincronizan en la nube?**
    No, todo está local. Para sincronizar en múltiples máquinas necesitarías sincronización manual o backend adicional.

    **¿Puedo cambiar moneda?**
    Actualmente es RD$ (Pesos Dominicanos). Para cambiar: Edita `lib/core/constants/app_config.dart`

    **¿Hay backup automático?**
    El backup se realiza automáticamente a SQLite local. Se recomienda backup manual semanal.

    **¿Cómo exportar datos?**
    Funcionalidad en desarrollo. Actualmente puedes:
    1. Generar PDFs de ventas
    2. Exportar desde SQLite usando herramientas externas

    **¿Puedo usar múltiples usuarios?**
    Sí, pero todos ven los mismos datos. No hay control de permisos por usuario (futuro).

    ---

    ## 📊 RESUMEN DE FUNCIONALIDADES

    | Módulo | Crear | Editar | Eliminar | Ver | Exportar |
    |--------|-------|--------|----------|-----|----------|
    | **Ventas** | ✅ | ✅ | ✅ | ✅ | PDF/Ticket |
    | **Cotizaciones** | ✅ | ✅ | ✅ | ✅ | PDF |
    | **Clientes** | ✅ | ✅ | ✅ | ✅ | - |
    | **Productos** | ✅ | ✅ | ✅ | ✅ | - |
    | **Empeños** | ✅ | ✅ | ✅ | ✅ | - |
    | **Servicios** | ✅ | ✅ | ✅ | ✅ | - |
    | **Temas** | - | ✅ | - | ✅ | - |
    | **Configuración** | - | ✅ | - | ✅ | - |

    ---

    ## 🔐 SEGURIDAD Y PRIVACIDAD

    ### **Datos Guardados Localmente**
    - Todas las transacciones en SQLite local
    - No se envía información a servidores externos
    - Datos bajo tu control completamente

    ### **Sesión de Usuario**
    - Cierre de sesión automático configurable
    - Contraseñas almacenadas de forma segura
    - Tokens de sesión con expiración

    ### **Backup de Datos**
    **Recomendación:**
    - Hacer backup semanal del archivo `.db`
    - Ubicación: `%APPDATA%\nilkas\databases\`
    - Copiar a unidad externa o cloud

    ---

    ## 📞 SOPORTE Y CONTACTO

    **Para reportar problemas:**
    1. Documenta el error/problema
    2. Incluye pasos para reproducir
    3. Captura de pantalla si es posible
    4. Versión de Flutter en uso
    5. Sistema operativo y versión

    **Información Técnica Útil:**
    ```
    Versión App: 1.0.0
    Framework: Flutter
    Plataforma: Windows Desktop
    BD: SQLite
    State Manager: Riverpod
    ```

    ---

    ## 📝 NOTAS FINALES

    ### ✅ Estado Actual del Sistema

    - ✅ Todos los módulos funcionales
    - ✅ 0 errores de compilación
    - ✅ Base de datos estable
    - ✅ Sistema de temas 100% operativo
    - ✅ Cotizaciones completamente refactorizadas
    - ✅ Tickets térmicos rediseñados
    - ✅ PDFs dinámicos y profesionales

    ### 🎯 Próximas Mejoras Planeadas

    - 📈 Reportes y estadísticas avanzadas
    - 📊 Gráficos de ventas
    - 💾 Backup automático a cloud
    - 📱 Sincronización entre dispositivos
    - 🔄 Control de múltiples sucursales
    - 👤 Control de permisos por usuario
    - 📧 Integración con email
    - 📦 Integración con courier

    ---

    **Documento Completo - Versión 1.0**  
    **Última actualización: Diciembre 2024**  
    **Status: ✅ LISTO PARA PRODUCCIÓN**

    ---

    *Para más información técnica, consulta la carpeta `/docs` del proyecto.*
