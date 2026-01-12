// EJEMPLOS PRÁCTICOS - Nuevo Sistema Elegante de Tickets

// ============================================================
// EJEMPLO 1: Configuración Profesional por Defecto
// ============================================================

void ejemplo1_ConfiguracionProfesional() {
  // Usar configuración profesional lista para usar
  final config = TicketLayoutConfig.professional80mm();
  // headerAlignment = 'center'
  // detailsAlignment = 'left'
  // totalsAlignment = 'right'

  final company = CompanyInfo(
    name: 'FULLTECH, SRL',
    rnc: '133080206',
    primaryPhone: '+1(829)531-8442',
    address: 'Centro Balber 9',
  );

  final builder = TicketBuilder(layout: config, company: company);

  // Generar ticket
  final ticketData = TicketData(
    type: 'venta',
    dateTime: DateTime.now(),
    ticketNumber: '001',
    items: [
      TicketItem(name: 'Producto 1', quantity: 2, unitPrice: 500.00),
      TicketItem(name: 'Producto 2', quantity: 1, unitPrice: 250.00),
    ],
  );

  final text = builder.buildPlainText(ticketData);
  print(text);

  // Resultado:
  // ========================================
  //         FULLTECH, SRL
  // RNC: 133080206 | Tel: +1(829)531-8442
  //       Centro Balber 9
  // ========================================
  // ...
}

// ============================================================
// EJEMPLO 2: Alineación Personalizada - Centrado
// ============================================================

void ejemplo2_TodoCentrado() {
  final config = TicketLayoutConfig(
    maxCharsPerLine: 42,
    headerAlignment: 'center',
    detailsAlignment: 'center',  // ← Centrado
    totalsAlignment: 'center',   // ← Centrado
  );

  // Resultado visual:
  // FULLTECH, SRL (centrado)
  //  Nombre: Cliente Demo (centrado)
  //  SUB-TOTAL: RDS 1,000.00 (centrado)
}

// ============================================================
// EJEMPLO 3: Alineación Personalizada - Izquierda
// ============================================================

void ejemplo3_TodoIzquierda() {
  final config = TicketLayoutConfig(
    maxCharsPerLine: 42,
    headerAlignment: 'left',
    detailsAlignment: 'left',
    totalsAlignment: 'left',
  );

  // Resultado visual:
  // FULLTECH, SRL (izquierda)
  // Nombre: Cliente Demo (izquierda)
  // SUB-TOTAL: RDS 1,000.00 (izquierda)
}

// ============================================================
// EJEMPLO 4: Usando alignText() para Casos Personalizados
// ============================================================

void ejemplo4_AlignTextGenerico() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  final w = config.maxCharsPerLine; // 42

  // Alineación a la izquierda
  print(builder.alignText('Nombre: Juan', w, 'left'));
  // Resultado: "Nombre: Juan                        "

  // Alineación al centro
  print(builder.alignText('TÍTULO', w, 'center'));
  // Resultado: "                 TÍTULO             "

  // Alineación a la derecha
  print(builder.alignText('RD$ 1,000.00', w, 'right'));
  // Resultado: "                         RD$ 1,000.00"
}

// ============================================================
// EJEMPLO 5: Crear Líneas Separadoras
// ============================================================

void ejemplo5_SeparadoresPersonalizados() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  final w = config.maxCharsPerLine;

  // Línea con guiones (por defecto)
  print(builder.sepLine(w));
  // Resultado: "------------------------------------------"

  // Línea con caracteres iguales
  print(builder.sepLine(w, '='));
  // Resultado: "=========================================="

  // Línea del 60% del ancho (para separación elegante)
  final sepWidth = (w * 0.6).round();
  print(builder.sepLine(sepWidth));
  // Resultado: "--------------------------"
}

// ============================================================
// EJEMPLO 6: Totales Alineados según Configuración
// ============================================================

void ejemplo6_TotalesAlineados() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  final w = config.maxCharsPerLine;
  final ta = config.totalsAlignment; // 'right'

  // Usando totalsLine con alineación configurable
  print(builder.totalsLine('SUB-TOTAL', 'RD$ 1,000.00', w, ta));
  // Resultado: "           SUB-TOTAL: RD$ 1,000.00"

  print(builder.totalsLine('ITBIS (18%)', 'RD$ 180.00', w, ta));
  // Resultado: "           ITBIS (18%): RD$ 180.00"

  print(builder.totalsLine('TOTAL', 'RD$ 1,180.00', w, ta));
  // Resultado: "               TOTAL: RD$ 1,180.00"
}

// ============================================================
// EJEMPLO 7: Verificar Ancho Real de la Impresora
// ============================================================

void ejemplo7_VerificarAncho() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  // Generar regla de debug
  final ruler = builder.buildDebugRuler();
  print(ruler);
  // Salida: 0123456789012345678901234567890123456789012

  // Imprimir en la impresora térmica
  // Si se corta por el borde derecho, reduce maxCharsPerLine

  // También puedes generar el ticket completo con regla
  final ticketData = TicketData(
    type: 'venta',
    dateTime: DateTime.now(),
    ticketNumber: '001',
    items: [
      TicketItem(name: 'Producto Test', quantity: 1, unitPrice: 100.00),
    ],
  );

  final ticketWithRuler = builder.buildPlainTextWithDebugRuler(ticketData);
  print(ticketWithRuler);
  // Muestra ticket con regla al inicio para debugging
}

// ============================================================
// EJEMPLO 8: Generar PDF e Imprimir
// ============================================================

void ejemplo8_GenerarPDFimprimirTermica() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(
      name: 'FULLTECH, SRL',
      rnc: '133080206',
      primaryPhone: '+1(829)531-8442',
      address: 'Centro Balber 9',
    ),
  );

  final ticketData = TicketData(
    type: 'venta',
    dateTime: DateTime.now(),
    ticketNumber: '001',
    items: [
      TicketItem(name: 'Producto 1', quantity: 2, unitPrice: 500.00),
    ],
  );

  // Generar texto para vista previa
  final plainText = builder.buildPlainText(ticketData);
  print('VISTA PREVIA:');
  print(plainText);

  // Generar PDF para impresión térmica
  final pdfDoc = builder.buildPdf(ticketData);

  // El PDF usa el MISMO layout que el texto plano
  // Garantía: what you see is what you print
}

// ============================================================
// EJEMPLO 9: Columnas Fijas para Items
// ============================================================

void ejemplo9_ColumnasFixedWidth() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  final w = config.maxCharsPerLine;

  // Anchos fijos
  final cantWidth = 5;
  final priceWidth = 10;
  final productWidth = w - cantWidth - priceWidth - 2;

  // Cabecera
  final header =
      builder.alignText('CANT', cantWidth, 'left') + ' ' +
      builder.alignText('PRODUCTO', productWidth, 'left') + ' ' +
      builder.alignText('PRECIO', priceWidth, 'right');

  print(header);
  // CANT  PRODUCTO                 PRECIO

  // Items
  final item1 =
      builder.alignText('2', cantWidth, 'left') + ' ' +
      builder.alignText('Producto Largo', productWidth, 'left') + ' ' +
      builder.alignText('500.00', priceWidth, 'right');

  print(item1);
  // 2     Producto Largo           500.00

  // Si el nombre es muy largo, se trunca automáticamente
  final item2 =
      builder.alignText('1', cantWidth, 'left') + ' ' +
      builder.alignText(
          'Producto Con Nombre Muy Muy Largo', productWidth, 'left') + ' ' +
      builder.alignText('1000.00', priceWidth, 'right');

  print(item2);
  // 1     Producto Con Nombre Muy   1000.00
  // (el nombre se trunca a productWidth caracteres)
}

// ============================================================
// EJEMPLO 10: Guardar y Cargar Configuración en BD
// ============================================================

void ejemplo10_GuardarEnBD() {
  // Supposing you have a PrinterSettingsModel
  final printerSettings = PrinterSettingsModel(
    // ... existing fields ...
    headerAlignment: 'center',
    detailsAlignment: 'left',
    totalsAlignment: 'right',
  );

  // Save to database
  // await printerSettingsRepo.update(printerSettings);

  // Load from database
  // final loaded = await printerSettingsRepo.getSettings();
  // final config = TicketLayoutConfig.fromPrinterSettings(loaded);

  // Use config
  // final builder = TicketBuilder(layout: config, company: company);
}

// ============================================================
// EJEMPLO 11: Migración - Código Anterior vs Nuevo
// ============================================================

void ejemplo11_MigracionDesdeVersionAnterior() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  final w = config.maxCharsPerLine;
  final buffer = StringBuffer();

  // ❌ ANTES (aún funciona pero no recomendado)
  buffer.writeln(builder.centerSafe('TÍTULO', w));
  buffer.writeln(builder.padRightSafe('Nombre: Cliente', w));
  buffer.writeln(builder.totalLine('TOTAL', 'RD$ 1000.00', w));

  // ✅ AHORA (recomendado - más flexible)
  buffer.writeln(builder.alignText('TÍTULO', w, 'center'));
  buffer.writeln(builder.alignText('Nombre: Cliente', w, 'left'));
  buffer.writeln(builder.totalsLine('TOTAL', 'RD$ 1000.00', w, 'right'));

  // La diferencia es que alignText() acepta cualquier alineación
  // y es más genérica y reutilizable
}

// ============================================================
// EJEMPLO 12: Diseño Comparativo - Antes vs Después
// ============================================================

/*
ANTES (Viejo):
================================================
         FULLTECH, SRL
      RNC: 133080206 | Tel: 829-555-1234
           Centro Balber 9
================================================

FACTURA                     FECHA: 29/12/2025
                           TICKET: #000001
------------------------------------------------
DATOS DEL CLIENTE:
Nombre: Cliente Demo
Teléfono: (809) 555-1234
RNC/Cédula: 001-0000000
------------------------------------------------

DESCRIPCIÓN      CANT. PRECIO     TOTAL
------------------------------------------------
Producto 1         2    150.00    300.00
Producto 2         1    250.00    250.00
------------------------------------------------

                 SUB-TOTAL: RD$ 1,000.00
                DESCUENTO: RD$   200.00
                ITBIS (18%): RD$   180.00
                 ----------
                 TOTAL: RD$ 980.00
================================================
         ¡GRACIAS POR LA COMPRA!
       No se aceptan devoluciones sin
           presentar este ticket.
================================================

DESPUÉS (Nuevo - Elegante):
========================================
         FULLTECH, SRL
RNC: 133080206 | Tel: +1(829)531-8442
        Centro Balber 9
========================================

FACTURA                 FECHA: 29/12/2025
                        TICKET: #DEMO-001
----------------------------------------

Cajero: Junior

DATOS DEL CLIENTE:
Nombre: Cliente Demo
Teléfono: (809) 555-1234
----------------------------------------

CANT  PRODUCTO                 PRECIO
----------------------------------------
2     Producto de Prueba       500.00
1     Otro producto            200.00
----------------------------------------

               SUB-TOTAL: RDS 1,000.00
              ITBIS (18%): RDS   180.00
               -----
                TOTAL: RDS 1,180.00

Gracias por su compra
No se aceptan devoluciones sin
presentar este ticket.

VENTAJAS DEL NUEVO DISEÑO:
✅ Más limpio y menos decoraciones
✅ Columnas de items más alineadas
✅ Separadores elegantes (no líneas largas)
✅ Alineación configurable por sección
✅ Mejor visual general
✅ Menos "ruido" visual
*/

// ============================================================
// EJEMPLO 13: Debugging - Encontrar el Problema
// ============================================================

void ejemplo13_DebugDepuración() {
  final config = TicketLayoutConfig.professional80mm();
  final builder = TicketBuilder(
    layout: config,
    company: CompanyInfo(name: 'Mi Empresa'),
  );

  // PASO 1: Verificar el ancho real
  print('PASO 1: Regla de debug');
  print(builder.buildDebugRuler());
  // Si se corta: reduce maxCharsPerLine

  // PASO 2: Verificar configuración
  print('\nPASO 2: Configuración');
  print('maxCharsPerLine: ${config.maxCharsPerLine}');
  print('headerAlignment: ${config.headerAlignment}');
  print('detailsAlignment: ${config.detailsAlignment}');
  print('totalsAlignment: ${config.totalsAlignment}');

  // PASO 3: Generar ticket con debug
  print('\nPASO 3: Ticket con debug');
  final ticketData = TicketData(
    type: 'venta',
    dateTime: DateTime.now(),
    ticketNumber: '001',
    items: [
      TicketItem(name: 'Producto Test Muy Largo', quantity: 1, unitPrice: 500),
    ],
  );

  print(builder.buildPlainTextWithDebugRuler(ticketData));

  // PASO 4: Comparar visual
  print('\nPASO 4: Verificar visual');
  // Imprime en la impresora térmica
  // Verifica que:
  // - No se corta nada por los lados
  // - Las columnas están alineadas
  // - Los totales están correctamente alineados
}

// ============================================================
// TIPOS Y CONSTANTES
// ============================================================

// Valores permitidos para alineación
const String ALIGN_LEFT = 'left';
const String ALIGN_CENTER = 'center';
const String ALIGN_RIGHT = 'right';

// Configuraciones predefinidas
final defaultAlignments = {
  'professional': {'header': 'center', 'details': 'left', 'totals': 'right'},
  'centered': {'header': 'center', 'details': 'center', 'totals': 'center'},
  'leftAligned': {'header': 'left', 'details': 'left', 'totals': 'left'},
  'rightAligned': {'header': 'right', 'details': 'right', 'totals': 'right'},
};
