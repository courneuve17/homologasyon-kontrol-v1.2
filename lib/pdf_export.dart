// PDF cikti olusturma (FR978 formuna benzer tablo duzeni)
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'main.dart';

// PDF varsayilan yazi tipi Turkce karakterleri desteklemez, bu yuzden ASCII'ye cevrilir.
const Map<String, String> _trMap = {
  '\u00e7': 'c',
  '\u00c7': 'C',
  '\u011f': 'g',
  '\u011e': 'G',
  '\u0131': 'i',
  '\u0130': 'I',
  '\u00f6': 'o',
  '\u00d6': 'O',
  '\u015f': 's',
  '\u015e': 'S',
  '\u00fc': 'u',
  '\u00dc': 'U',
};

String asciiText(String s) {
  final b = StringBuffer();
  for (final r in s.runes) {
    final ch = String.fromCharCode(r);
    if (_trMap.containsKey(ch)) {
      b.write(_trMap[ch]);
    } else if (r == 10 || (r >= 32 && r < 127)) {
      b.write(ch);
    } else {
      b.write('?');
    }
  }
  return b.toString();
}

String _resultLabel(String? r) {
  switch (r) {
    case resultUygun:
      return 'Uygun';
    case resultUygunDegil:
      return 'Uygun Degil';
    case resultUygulanmaz:
      return 'Uygulanmaz';
    default:
      return '-';
  }
}

Future<Uint8List> buildInspectionPdf(InspectionData d) async {
  final doc = pw.Document();

  pw.Widget cell(String t,
      {bool isBold = false, PdfColor? color, double size = 8}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(3),
      child: pw.Text(
        asciiText(t),
        style: pw.TextStyle(
          fontSize: size,
          fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: color,
        ),
      ),
    );
  }

  final n = DateTime.now();
  String two(int x) => x.toString().padLeft(2, '0');
  final date =
      '${two(n.day)}.${two(n.month)}.${n.year} ${two(n.hour)}:${two(n.minute)}';

  final content = <pw.Widget>[];

  content.add(pw.Text(
    asciiText(meta['title'] as String),
    style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
  ));
  content.add(pw.SizedBox(height: 2));
  content.add(pw.Text(
    asciiText('${meta['formCode']} - ${meta['revision']}    Tarih: $date'),
    style: pw.TextStyle(fontSize: 9),
  ));
  content.add(pw.SizedBox(height: 8));

  content.add(pw.Table(
    border: pw.TableBorder.all(width: 0.5),
    columnWidths: {
      0: pw.FlexColumnWidth(2),
      1: pw.FlexColumnWidth(3),
    },
    children: [
      for (final f in headerFields)
        pw.TableRow(children: [
          cell(f['label'] as String, isBold: true),
          cell(d.header[f['key']] ?? ''),
        ]),
    ],
  ));

  for (final sec in sections) {
    content.add(pw.SizedBox(height: 10));
    content.add(pw.Container(
      width: double.infinity,
      color: PdfColors.grey300,
      padding: const pw.EdgeInsets.all(4),
      child: pw.Text(
        asciiText('${sec['id']}. ${sec['title']}'),
        style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
      ),
    ));

    final rows = <pw.TableRow>[
      pw.TableRow(children: [
        cell('No', isBold: true),
        cell('Kontrol', isBold: true),
        cell('Tip', isBold: true),
        cell('Sonuc', isBold: true),
        cell('Aciklama / Olcum', isBold: true),
      ]),
    ];

    for (final it in itemsOf(sec)) {
      final id = it['id'] as String;
      final ms = (it['measurements'] as List).cast<Map<String, dynamic>>();
      final extra = <String>[];
      for (final m in ms) {
        final v = d.measures['$id.${m['key']}'] ?? '';
        if (v.trim().isNotEmpty) {
          extra.add('${m['label']}: $v ${m['unit']}');
        }
      }
      final note = (d.notes[id] ?? '').trim();
      if (note.isNotEmpty) extra.add(note);

      final res = d.results[id];
      rows.add(pw.TableRow(children: [
        cell(id),
        cell(it['text'] as String),
        cell((it['type'] as String?) ?? ''),
        cell(
          _resultLabel(res),
          isBold: res == resultUygunDegil,
          color: res == resultUygunDegil ? PdfColors.red : null,
        ),
        cell(extra.join('\n')),
      ]));
    }

    content.add(pw.Table(
      border: pw.TableBorder.all(width: 0.5),
      columnWidths: {
        0: pw.FixedColumnWidth(30),
        1: pw.FlexColumnWidth(5),
        2: pw.FixedColumnWidth(24),
        3: pw.FixedColumnWidth(52),
        4: pw.FlexColumnWidth(3),
      },
      children: rows,
    ));
  }

  final photoItems = kIsWeb
      ? <Map<String, dynamic>>[]
      : allItems
      .where((i) => (d.photos[i['id']] ?? <String>[]).isNotEmpty)
      .toList();
  if (photoItems.isNotEmpty) {
    content.add(pw.SizedBox(height: 14));
    content.add(pw.Text(
      'FOTOGRAF EKLERI',
      style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
    ));
    for (final it in photoItems) {
      final id = it['id'] as String;
      final imgs = <pw.Widget>[];
      for (final name in d.photos[id]!) {
        final f = File('$photoDir/$name');
        if (await f.exists()) {
          final bytes = await f.readAsBytes();
          imgs.add(pw.Image(pw.MemoryImage(bytes),
              width: 170, height: 125, fit: pw.BoxFit.cover));
        }
      }
      if (imgs.isEmpty) continue;
      content.add(pw.SizedBox(height: 6));
      content.add(pw.Text(
        asciiText('$id  ${it['text']}'),
        style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold),
      ));
      content.add(pw.SizedBox(height: 3));
      content.add(pw.Wrap(spacing: 6, runSpacing: 6, children: imgs));
    }
  }

  content.add(pw.SizedBox(height: 16));
  content.add(pw.Table(
    border: pw.TableBorder.all(width: 0.5),
    children: [
      pw.TableRow(children: [
        cell('', isBold: true),
        cell('Adi Soyadi', isBold: true),
        cell('Sicil No', isBold: true),
        cell('Imza', isBold: true),
      ]),
      for (final b in signatureBlocks)
        pw.TableRow(children: [
          cell('${b['label']}', isBold: true),
          cell(d.signatures['${b['key']}.full_name'] ?? ''),
          cell(d.signatures['${b['key']}.registry_no'] ?? ''),
          pw.SizedBox(height: 40),
        ]),
    ],
  ));

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
          'Sayfa ${ctx.pageNumber}/${ctx.pagesCount}',
          style: pw.TextStyle(fontSize: 8),
        ),
      ),
      build: (ctx) => content,
    ),
  );

  return doc.save();
}
