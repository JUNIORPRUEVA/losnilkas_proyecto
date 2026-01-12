// 📝 EJEMPLO PRÁCTICO: Uso del Sistema de Alineación de Tickets

import 'package:nilkas/core/printing/models/models.dart';

void main() {
  // ============================================================
  // EJEMPLO 1: Crear datos de prueba
  // ============================================================

  final companyInfo = CompanyInfo(
    name: 'Mi Empresa Dominicana S.R.L.',
    rnc: '123-4567-8',
    primaryPhone: '809-555-1234',
    address: 'Av. Independencia #123, Santo Domingo',
  );

  final clientData = ClientData(
    name: 'Juan Pérez García López Rodríguez',
    rnc: '001-0123456-7',
    phone: '809-555-1234',
  );

  final ticketData = TicketData(
    type: TicketType.sale,
    ticketNumber: 154,
    dateTime: DateTime.now(),
    client: clientData,
    items: [
      TicketItemData(
        name: 'Camisa Oxford Manga Larga',
        quantity: 2,
        unitPrice: 150.00,
        total: 300.00,
      ),
      TicketItemData(
        name: 'Pantalón Casual',
        quantity: 1,
        unitPrice: 250.00,
        total: 250.00,
      ),
    ],
    subtotal: 550.00,
    itbis: 99.00,
    discount: 0,
    total: 649.00,
    paymentMethod: 'Efectivo',
    paidAmount: 700.00,
    changeAmount: 51.00,
  );

  // ============================================================
  // EJEMPLO 2: Crear configuración de layout
  // ============================================================

  final layoutConfig = TicketLayoutConfig(
    maxCharsPerLine: 42,  // Ajusta según tu impresora
    fontFamily: TicketFontFamily.courier,
    fontSize: TicketFontSize.medium,
    fontSizeLevel: 5,     // 1-10
    lineSpacingLevel: 5,  // 1-10
    sectionSpacingLevel: 5, // 1-10
    showCompanyInfo: true,
    showClientInfo: true,
    showTotalsBreakdown: true,
    showPaymentInfo: true,
    footerMessage: '¡Gracias por su compra!',
    paperWidthMm: 80,
  );

  // ============================================================
  // EJEMPLO 3: Crear builder y generar ticket
  // ============================================================

  final builder = TicketBuilder(
    layout: layoutConfig,
    company: companyInfo,
  );

  // ============================================================
  // CASO A: Solo verificar el ancho (SIN debug)
  // ============================================================

  final plainTicket = builder.buildPlainText(ticketData);
  print('=== TICKET NORMAL ===');
  print(plainTicket);

  // ============================================================
  // CASO B: Verificar ancho CON regla de debug
  // ============================================================

  final ticketWithDebug = builder.buildPlainTextWithDebugRuler(ticketData);
  print('\n=== TICKET CON DEBUG RULER ===');
  print(ticketWithDebug);

  // ============================================================
  // CASO C: Solo obtener la regla para medir
  // ============================================================

  final ruler = builder.buildDebugRuler();
  print('\n=== SOLO REGLA DE DEBUG ===');
  print(ruler);
  print('Ancho: ${ruler.length} caracteres');

  // ============================================================
  // CASO D: Generar PDF para impresión
  // ============================================================

  final pdfDoc = builder.buildPdf(ticketData);
  // pdfDoc.save(); // Guardar a archivo

  // ============================================================
  // CASO E: Pruebas de las funciones Safe
  // ============================================================

  print('\n=== PRUEBAS DE FUNCIONES SAFE ===');

  // Ejemplo: Rellenar a la derecha
  final textRight = builder.padRightSafe('Hola', 20);
  print('padRightSafe: [$textRight] (longitud: ${textRight.length})');

  // Ejemplo: Rellenar a la izquierda
  final textLeft = builder.padLeftSafe('100.00', 10);
  print('padLeftSafe: [$textLeft] (longitud: ${textLeft.length})');

  // Ejemplo: Centrar
  final textCenter = builder.centerSafe('TITULO', 20);
  print('centerSafe: [$textCenter] (longitud: ${textCenter.length})');

  // Ejemplo: Repetir carácter
  final line = builder.repeatedChar('=', 42);
  print('repeatedChar: [$line] (longitud: ${line.length})');

  // Ejemplo: Alinear total
  final totalLine =
      builder.totalLine('TOTAL', 'RD\$ 1,234.56', layoutConfig.maxCharsPerLine);
  print('totalLine: [$totalLine] (longitud: ${totalLine.length})');

  // ============================================================
  // CASO F: Visualizar en widget Flutter (ejemplo)
  // ============================================================

  // En tu widget Flutter:
  /*
  @override
  Widget build(BuildContext context) {
    return UnifiedTicketPreviewWidget(
      settings: settings,
      company: companyInfo,
      data: ticketData,
    );
  }
  */
}

// ============================================================
// PASO A PASO: Ajustar maxCharsPerLine
// ============================================================

/*
1. Ejecuta el ejemplo y obtén la regla de debug:
   OUTPUT:
   === SOLO REGLA DE DEBUG ===
   0123456789012345678901234567890123456789012
   Ancho: 42 caracteres

2. Si LA REGLA SE VE COMPLETA en tu impresora:
   ✅ maxCharsPerLine = 42 es correcto
   
3. Si LA REGLA SE CORTA por el lado derecho:
   ❌ maxCharsPerLine = 42 es DEMASIADO grande
   → Cambia a 38, 35, 32, etc.
   
4. Si HAY ESPACIO EN BLANCO A LA DERECHA:
   ❌ maxCharsPerLine = 42 es DEMASIADO pequeño
   → Cambia a 45, 48, etc.

5. Una vez encontrado el valor correcto:
   - Edita lib/core/printing/models/ticket_layout_config.dart
   - Cambia línea ~92: this.maxCharsPerLine = 42,
   - Usa ese valor en todos los layouts
*/

// ============================================================
// VERIFICACIÓN VISUAL DE ALINEACIÓN
// ============================================================

/*
El ticket generado debe verse así (sin cortes):

==========================================
     MI EMPRESA DOMINICANA S.R.L.
  RNC: 123-4567-8 | Tel: 809-555-1234
   Av. Independencia #123, Santo Domingo
==========================================

FACTURA                         FECHA: 29/12/2024
                                TICKET: #000154

------------------------------------------
DATOS DEL CLIENTE:
Nombre: Juan Pérez García López Rodríguez
RNC/Cédula: 001-0123456-7
Teléfono: 809-555-1234
------------------------------------------

DESCRIPCIÓN      CANT. PRECIO     TOTAL
------------------------------------------
Camisa Oxford        2    150.00    300.00
Pantalón Casual      1    250.00    250.00
------------------------------------------

                    SUB-TOTAL: RD$   550.00
                   ITBIS (18%): RD$    99.00
                   ----------------------------
                      TOTAL: RD$   649.00

==========================================
       ¡GRACIAS POR LA COMPRA!
     No se aceptan devoluciones sin
           presentar este ticket.
==========================================

PUNTOS A VERIFICAR:
✓ Regla de números entera (no cortada)
✓ Encabezado centrado
✓ Columnas de items alineadas
✓ Totales alineados a la derecha
✓ Footer centrado
✓ SIN palabras cortadas en ningún lado
*/

// ============================================================
// DEBUGGING: Verificar longitud de cada línea
// ============================================================

/*
Para verificar que TODAS las líneas tienen exactamente
maxCharsPerLine caracteres:

final lines = ticketWithDebug.split('\n');
for (int i = 0; i < lines.length; i++) {
  final line = lines[i];
  print('Línea ${i}: ${line.length} chars -> $line');
}

Resultado esperado (todas las líneas = 42 caracteres):
Línea 0: 42 chars -> DEBUG RULER - Verify width fits:
Línea 1: 42 chars -> 0123456789012345678901234567890123456789012
Línea 2: 0 chars -> 
Línea 3: 42 chars -> ==========================================
...

Si una línea es MÁS LARGA que 42:
❌ Hay un BUG - usar padRightSafe() o centerSafe()

Si una línea es MÁS CORTA que 42:
⚠️  Normal si es línea vacía o final
*/
