import 'dart:io';
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../domain/entities/business_settings_entity.dart';
import '../../domain/entities/invoice_entity.dart';

class PdfInvoiceBuilder {
  PdfInvoiceBuilder._();

  static Future<Uint8List> buildInvoicePdf({
    required InvoiceEntity invoice,
    required BusinessSettingsEntity settings,
  }) async {
    final pw.Document document = pw.Document();
    final pw.MemoryImage? logoImage = await _loadLogo(settings.logoPath);

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        footer: (pw.Context context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: <pw.Widget>[
            pw.Text(
              'Thank you for your business!',
              style: const pw.TextStyle(fontSize: 9),
            ),
            pw.Text(
              '${context.pageNumber} / ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 9),
            ),
          ],
        ),
        build: (pw.Context context) => <pw.Widget>[
          _buildHeader(logoImage, settings),
          pw.SizedBox(height: 18),
          _buildMeta(invoice),
          pw.SizedBox(height: 18),
          _buildBillTo(invoice),
          pw.SizedBox(height: 18),
          _buildItemsTable(invoice),
          pw.SizedBox(height: 18),
          _buildTotals(invoice),
          pw.SizedBox(height: 16),
          _buildFooterInfo(settings),
        ],
      ),
    );

    return document.save();
  }

  static Future<pw.MemoryImage?> _loadLogo(String path) async {
    if (path.isEmpty) {
      return null;
    }
    final File logoFile = File(path);
    if (!logoFile.existsSync()) {
      return null;
    }
    return pw.MemoryImage(await logoFile.readAsBytes());
  }

  static pw.Widget _buildHeader(
    pw.MemoryImage? logo,
    BusinessSettingsEntity settings,
  ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: <pw.Widget>[
        if (logo != null)
          pw.Container(
            width: 72,
            height: 72,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey300),
            ),
            child: pw.Image(logo, fit: pw.BoxFit.contain),
          )
        else
          pw.Container(
            width: 72,
            height: 72,
            alignment: pw.Alignment.center,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey300),
            ),
            child: pw.Text('LOGO', style: const pw.TextStyle(fontSize: 10)),
          ),
        pw.SizedBox(width: 16),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: <pw.Widget>[
              pw.Text(
                settings.businessName,
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              if (settings.tagline.trim().isNotEmpty)
                pw.Text(
                  settings.tagline,
                  style: const pw.TextStyle(fontSize: 10),
                ),
              if (settings.address.trim().isNotEmpty)
                pw.Text(settings.address, textAlign: pw.TextAlign.right),
              if (settings.phone.trim().isNotEmpty)
                pw.Text(
                  'Phone: ${settings.phone}',
                  textAlign: pw.TextAlign.right,
                ),
              if (settings.email.trim().isNotEmpty)
                pw.Text(
                  'Email: ${settings.email}',
                  textAlign: pw.TextAlign.right,
                ),
              if (settings.gstin.trim().isNotEmpty)
                pw.Text(
                  'GSTIN: ${settings.gstin}',
                  textAlign: pw.TextAlign.right,
                ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildMeta(InvoiceEntity invoice) {
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey300),
          borderRadius: pw.BorderRadius.circular(6),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: <pw.Widget>[
            pw.Text(
              invoice.invoiceNumber,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 4),
            pw.Text('Issue: ${formatter.format(invoice.issuedDate)}'),
            pw.Text('Due: ${formatter.format(invoice.dueDate)}'),
          ],
        ),
      ),
    );
  }

  static pw.Widget _buildBillTo(InvoiceEntity invoice) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: <pw.Widget>[
        pw.Text(
          'Bill To',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
        ),
        pw.SizedBox(height: 4),
        pw.Text(invoice.clientSnapshot['name'] ?? '-'),
        pw.Text(invoice.clientSnapshot['address'] ?? ''),
        if ((invoice.clientSnapshot['gstin'] ?? '').isNotEmpty)
          pw.Text('GSTIN: ${invoice.clientSnapshot['gstin']}'),
      ],
    );
  }

  static pw.Widget _buildItemsTable(InvoiceEntity invoice) {
    final List<pw.TableRow> rows = <pw.TableRow>[
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.grey200),
        children: <pw.Widget>[
          _cell('#', isHeader: true),
          _cell('Description', isHeader: true),
          _cell('Qty', isHeader: true),
          _cell('Rate', isHeader: true),
          _cell('Amount', isHeader: true),
        ],
      ),
    ];

    for (int index = 0; index < invoice.items.length; index++) {
      final item = invoice.items[index];
      rows.add(
        pw.TableRow(
          decoration: pw.BoxDecoration(
            color: index.isEven ? PdfColors.white : PdfColors.grey50,
          ),
          children: <pw.Widget>[
            _cell('${index + 1}'),
            _cell(item.description),
            _cell(item.quantity.toStringAsFixed(2)),
            _cell(item.rate.toStringAsFixed(2)),
            _cell(item.amount.toStringAsFixed(2)),
          ],
        ),
      );
    }

    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.6),
      columnWidths: <int, pw.TableColumnWidth>{
        0: const pw.FixedColumnWidth(24),
        1: const pw.FlexColumnWidth(4),
        2: const pw.FlexColumnWidth(1),
        3: const pw.FlexColumnWidth(1.4),
        4: const pw.FlexColumnWidth(1.5),
      },
      children: rows,
    );
  }

  static pw.Widget _buildTotals(InvoiceEntity invoice) {
    final double discountAmount =
        invoice.subtotal * (invoice.discountPercent / 100);
    final double taxableAmount = invoice.subtotal - discountAmount;
    final double halfTax = invoice.taxAmount / 2;

    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Container(
        width: 240,
        padding: const pw.EdgeInsets.all(12),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey300),
          borderRadius: pw.BorderRadius.circular(6),
        ),
        child: pw.Column(
          children: <pw.Widget>[
            _amountRow('Subtotal', invoice.subtotal),
            _amountRow(
              'Discount (${invoice.discountPercent.toStringAsFixed(2)}%)',
              -discountAmount,
            ),
            if (invoice.isInterstate)
              _amountRow(
                'IGST (${invoice.taxPercent.toStringAsFixed(2)}%)',
                invoice.taxAmount,
              )
            else ...<pw.Widget>[
              _amountRow(
                'CGST (${(invoice.taxPercent / 2).toStringAsFixed(2)}%)',
                halfTax,
              ),
              _amountRow(
                'SGST (${(invoice.taxPercent / 2).toStringAsFixed(2)}%)',
                halfTax,
              ),
            ],
            pw.Divider(color: PdfColors.grey400),
            _amountRow(
              'Grand Total',
              taxableAmount + invoice.taxAmount,
              bold: true,
              large: true,
            ),
          ],
        ),
      ),
    );
  }

  static pw.Widget _buildFooterInfo(BusinessSettingsEntity settings) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: <pw.Widget>[
        pw.Text(
          'Payment Terms:',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(settings.defaultPaymentTerms),
        pw.SizedBox(height: 6),
        pw.Text(
          'Bank Details:',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(settings.bankDetails.isEmpty ? '-' : settings.bankDetails),
      ],
    );
  }

  static pw.Widget _cell(String text, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: isHeader ? 10 : 9,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  static pw.Widget _amountRow(
    String label,
    double amount, {
    bool bold = false,
    bool large = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: <pw.Widget>[
          pw.Text(
            label,
            style: pw.TextStyle(
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
              fontSize: large ? 12 : 10,
            ),
          ),
          pw.Text(
            amount.toStringAsFixed(2),
            style: pw.TextStyle(
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
              fontSize: large ? 12 : 10,
            ),
          ),
        ],
      ),
    );
  }
}
