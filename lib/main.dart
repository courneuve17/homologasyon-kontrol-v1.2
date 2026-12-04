// Homologasyon Kontrol Uygulamasi - Surum 1
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'form_data.dart';
import 'pdf_export.dart';

// ---------------- Sablon (form_data.dart icindeki JSON) ----------------
final Map<String, dynamic> template =
    jsonDecode(formTemplateJson) as Map<String, dynamic>;

Map<String, dynamic> get meta => template['meta'] as Map<String, dynamic>;

List<Map<String, dynamic>> get sections =>
    (template['sections'] as List).cast<Map<String, dynamic>>();

List<Map<String, dynamic>> get headerFields =>
    (template['headerFields'] as List).cast<Map<String, dynamic>>();

List<Map<String, dynamic>> get signatureBlocks =>
    (template['signatures'] as List).cast<Map<String, dynamic>>();

List<Map<String, dynamic>> itemsOf(Map<String, dynamic> section) =>
    (section['items'] as List).cast<Map<String, dynamic>>();

List<Map<String, dynamic>> get allItems =>
    [for (final s in sections) ...itemsOf(s)];

const resultUygun = 'uygun';
const resultUygunDegil = 'uygun_degil';
const resultUygulanmaz = 'uygulanmaz';

// ---------------- Sasi numarasi (VIN) kontrolu ----------------
String? vinCheck(String raw) {
  final v = raw.trim().toUpperCase();
  if (v.isEmpty) return null;
  if (v.length != 17) return 'Sasi no 17 karakter olmali (su an ${v.length})';
  if (!RegExp(r'^[A-HJ-NPR-Z0-9]+$').hasMatch(v)) {
    return 'Gecersiz karakter (I, O, Q kullanilmaz)';
  }
  const letters = 'ABCDEFGHJKLMNPRSTUVWXYZ';
  const letterVals = [1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 7, 9, 2, 3, 4, 5, 6, 7, 8, 9];
  const weights = [8, 7, 6, 5, 4, 3, 2, 10, 0, 9, 8, 7, 6, 5, 4, 3, 2];
  int sum = 0;
  for (int i = 0; i < 17; i++) {
    final ch = v[i];
    final n = int.tryParse(ch);
    final val = n ?? letterVals[letters.indexOf(ch)];
    sum += val * weights[i];
  }
  final r = sum % 11;
  final expected = r == 10 ? 'X' : r.toString();
  if (v[8] != expected) {
    return 'UYARI: 9. hane kontrol basamagi uyusmuyor (beklenen: $expected)';
  }
  return null;
}

// ---------------- Kayit verisi ----------------
class InspectionData {
  Map<String, String> header;
  Map<String, String> results;
  Map<String, String> notes;
  Map<String, String> measures;
  Map<String, String> signatures;
  Map<String, List<String>> photos;

  InspectionData({
    Map<String, String>? header,
    Map<String, String>? results,
    Map<String, String>? notes,
    Map<String, String>? measures,
    Map<String, String>? signatures,
    Map<String, List<String>>? photos,
  })  : header = header ?? {},
        results = results ?? {},
        notes = notes ?? {},
        measures = measures ?? {},
        signatures = signatures ?? {},
        photos = photos ?? {};

  Map<String, dynamic> toJson() => {
        'header': header,
        'results': results,
        'notes': notes,
        'measures': measures,
        'signatures': signatures,
        'photos': photos,
      };

  static Map<String, String> _m(dynamic x) => x == null
      ? <String, String>{}
      : (x as Map).map((k, v) => MapEntry(k.toString(), v.toString()));

  static Map<String, List<String>> _p(dynamic x) => x == null
      ? <String, List<String>>{}
      : (x as Map).map((k, v) => MapEntry(
          k.toString(), (v as List).map((e) => e.toString()).toList()));

  factory InspectionData.fromJson(Map<String, dynamic> j) => InspectionData(
        header: _m(j['header']),
        results: _m(j['results']),
        notes: _m(j['notes']),
        measures: _m(j['measures']),
        signatures: _m(j['signatures']),
        photos: _p(j['photos']),
      );
}

const _storageKey = 'current_inspection_v1';

Future<InspectionData?> loadSaved() async {
  final p = await SharedPreferences.getInstance();
  final s = p.getString(_storageKey);
  if (s == null) return null;
  try {
    return InspectionData.fromJson(jsonDecode(s) as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
}

Future<void> saveData(InspectionData d) async {
  final p = await SharedPreferences.getInstance();
  await p.setString(_storageKey, jsonEncode(d.toJson()));
}

// ---------------- Uygulama ----------------
// Fotograflarin saklandigi klasor (uygulama acilirken belirlenir)
String photoDir = '';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    photoDir = (await getApplicationDocumentsDirectory()).path;
  }
  runApp(const HomologasyonApp());
}

class HomologasyonApp extends StatelessWidget {
  const HomologasyonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Homologasyon Kontrol',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

// ---------------- Ana ekran ----------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  InspectionData? saved;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await loadSaved();
    if (!mounted) return;
    setState(() {
      saved = s;
      loading = false;
    });
  }

  Future<void> _open(InspectionData d) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => FormScreen(data: d)),
    );
    _load();
  }

  Future<void> _startNew() async {
    if (saved != null) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Yeni kontrol'),
          content: const Text('Kayitli kontrol silinecek. Emin misiniz?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: const Text('Vazgec')),
            FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: const Text('Sil ve yeni baslat')),
          ],
        ),
      );
      if (ok != true) return;
    }
    final d = InspectionData();
    await saveData(d);
    if (!mounted) return;
    _open(d);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Homologasyon Kontrol')),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      meta['title'] as String,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text('${meta['formCode']} - ${meta['revision']}'),
                    const SizedBox(height: 32),
                    if (saved != null) ...[
                      FilledButton.icon(
                        onPressed: () => _open(saved!),
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Kayitli kontrole devam et'),
                      ),
                      const SizedBox(height: 12),
                    ],
                    OutlinedButton.icon(
                      onPressed: _startNew,
                      icon: const Icon(Icons.add),
                      label: const Text('Yeni kontrol baslat'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

// ---------------- Kontrol formu ekrani ----------------
class FormScreen extends StatefulWidget {
  final InspectionData data;
  const FormScreen({super.key, required this.data});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  InspectionData get d => widget.data;

  Widget _field({
    required String fieldKey,
    required String initial,
    required String label,
    required ValueChanged<String> onChanged,
    TextInputType? keyboard,
    String? error,
    TextCapitalization cap = TextCapitalization.none,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextFormField(
        key: ValueKey(fieldKey),
        initialValue: initial,
        keyboardType: keyboard,
        textCapitalization: cap,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          errorText: error,
          errorMaxLines: 2,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (v) {
          onChanged(v);
          saveData(d);
          setState(() {});
        },
      ),
    );
  }

  Future<void> _addPhoto(String id, ImageSource source) async {
    try {
      final x = await ImagePicker()
          .pickImage(source: source, maxWidth: 1280, imageQuality: 70);
      if (x == null) return;
      final name = 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
      await File(x.path).copy('$photoDir/$name');
      setState(() {
        d.photos.putIfAbsent(id, () => <String>[]).add(name);
      });
      saveData(d);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Fotograf eklenemedi: $e')),
      );
    }
  }

  Future<void> _showPhoto(String id, String name) async {
    final del = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        contentPadding: const EdgeInsets.all(8),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 400),
          child: Image.file(File('$photoDir/$name'), fit: BoxFit.contain),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Kapat')),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Sil')),
        ],
      ),
    );
    if (del == true) {
      setState(() {
        d.photos[id]?.remove(name);
        if ((d.photos[id] ?? <String>[]).isEmpty) d.photos.remove(id);
      });
      saveData(d);
      try {
        await File('$photoDir/$name').delete();
      } catch (_) {}
    }
  }

  Widget _photoRow(String id) {
    if (kIsWeb) return const SizedBox.shrink(); // web onizlemede foto yok
    final list = d.photos[id] ?? <String>[];
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _addPhoto(id, ImageSource.camera),
                icon: const Icon(Icons.photo_camera),
                label: const Text('Foto cek'),
              ),
              OutlinedButton.icon(
                onPressed: () => _addPhoto(id, ImageSource.gallery),
                icon: const Icon(Icons.photo_library),
                label: const Text('Galeri'),
              ),
            ],
          ),
          if (list.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final name in list)
                    GestureDetector(
                      onTap: () => _showPhoto(id, name),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.file(
                          File('$photoDir/$name'),
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(
                            width: 72,
                            height: 72,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.broken_image),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _headerCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Arac Bilgileri',
                style: Theme.of(context).textTheme.titleMedium),
            for (final f in headerFields)
              _field(
                fieldKey: 'header-${f['key']}',
                initial: d.header[f['key']] ?? '',
                label: '${f['label']}${f['required'] == true ? ' *' : ''}',
                cap: f['type'] == 'vin'
                    ? TextCapitalization.characters
                    : TextCapitalization.none,
                error: f['type'] == 'vin'
                    ? vinCheck(d.header[f['key']] ?? '')
                    : null,
                onChanged: (v) => d.header[f['key'] as String] = v,
              ),
          ],
        ),
      ),
    );
  }

  Widget _choice(String id, String value, String label, Color color) {
    final selected = d.results[id] == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: color.withAlpha(90),
      onSelected: (_) {
        setState(() {
          if (selected) {
            d.results.remove(id);
          } else {
            d.results[id] = value;
          }
        });
        saveData(d);
      },
    );
  }

  Widget _itemCard(Map<String, dynamic> item) {
    final id = item['id'] as String;
    final type = item['type'] as String?;
    final hint = item['hint'] as String?;
    final ms = (item['measurements'] as List).cast<Map<String, dynamic>>();
    final result = d.results[id];
    final note = d.notes[id] ?? '';
    final needsNote = result == resultUygunDegil && note.trim().isEmpty;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(id,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(width: 8),
                if (type != null)
                  Chip(
                      label: Text(type),
                      visualDensity: VisualDensity.compact),
              ],
            ),
            const SizedBox(height: 4),
            Text(item['text'] as String),
            if (hint != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(hint,
                    style:
                        TextStyle(color: Colors.orange.shade800, fontSize: 12)),
              ),
            for (final m in ms)
              _field(
                fieldKey: 'm-$id-${m['key']}',
                initial: d.measures['$id.${m['key']}'] ?? '',
                label: '${m['label']} (${m['unit']})',
                keyboard: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (v) => d.measures['$id.${m['key']}'] = v,
              ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                _choice(id, resultUygun, 'Uygun', Colors.green),
                _choice(id, resultUygunDegil, 'Uygun Degil', Colors.red),
                _choice(id, resultUygulanmaz, 'Uygulanmaz', Colors.grey),
              ],
            ),
            _field(
              fieldKey: 'note-$id',
              initial: note,
              label: result == resultUygunDegil
                  ? 'Aciklama (zorunlu)'
                  : 'Aciklama',
              error: needsNote ? 'Uygun degil icin aciklama yazin' : null,
              maxLines: 3,
              onChanged: (v) => d.notes[id] = v,
            ),
            _photoRow(id),
          ],
        ),
      ),
    );
  }

  Widget _sectionTile(Map<String, dynamic> sec) {
    final items = itemsOf(sec);
    final done = items.where((i) => d.results.containsKey(i['id'])).length;
    final note = sec['note'] as String?;
    return Card(
      child: ExpansionTile(
        title: Text('${sec['id']}. ${sec['title']}'),
        subtitle: Text('$done/${items.length} tamamlandi'),
        childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        children: [
          if (note != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(note,
                  style: const TextStyle(
                      fontStyle: FontStyle.italic, fontSize: 12)),
            ),
          for (final it in items) _itemCard(it),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = allItems.length;
    final done = allItems.where((i) => d.results.containsKey(i['id'])).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kontrol Formu'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                Expanded(
                    child: LinearProgressIndicator(
                        value: total == 0 ? 0 : done / total)),
                const SizedBox(width: 8),
                Text('$done/$total'),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _headerCard(),
          const SizedBox(height: 8),
          for (final s in sections) _sectionTile(s),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => SummaryScreen(data: d)),
            ),
            icon: const Icon(Icons.fact_check),
            label: const Text('Ozet ve Imza'),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ---------------- Ozet ve imza ekrani ----------------
class SummaryScreen extends StatefulWidget {
  final InspectionData data;
  const SummaryScreen({super.key, required this.data});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  InspectionData get d => widget.data;

  bool busy = false;

  Future<void> _sharePdf() async {
    setState(() => busy = true);
    try {
      final bytes = await buildInspectionPdf(d);
      final chassis = asciiText((d.header['chassis_no'] ?? '').trim());
      final safe = chassis.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
      final name = 'FR978_${safe.isEmpty ? 'kontrol' : safe}.pdf';
      await Printing.sharePdf(bytes: bytes, filename: name);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF olusturulamadi: $e')),
        );
      }
    }
    if (mounted) setState(() => busy = false);
  }

  Widget _sigField(String key, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextFormField(
        key: ValueKey('sig-$key'),
        initialValue: d.signatures[key] ?? '',
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (v) {
          d.signatures[key] = v;
          saveData(d);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = allItems;
    int count(String v) => items.where((i) => d.results[i['id']] == v).length;
    final answered = items.where((i) => d.results.containsKey(i['id'])).length;
    final bad = items.where((i) => d.results[i['id']] == resultUygunDegil).toList();
    final missingHeader = headerFields
        .where((f) =>
            f['required'] == true &&
            (d.header[f['key']] ?? '').trim().isEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Ozet ve Imza')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sonuc ozeti',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('Uygun: ${count(resultUygun)}'),
                  Text('Uygun Degil: ${count(resultUygunDegil)}'),
                  Text('Uygulanmaz: ${count(resultUygulanmaz)}'),
                  Text('Cevaplanmamis: ${items.length - answered}'),
                ],
              ),
            ),
          ),
          if (missingHeader.isNotEmpty)
            Card(
              color: Colors.orange.shade100,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                    'Eksik zorunlu alanlar: ${missingHeader.map((f) => f['label']).join(', ')}'),
              ),
            ),
          if (bad.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Uygun olmayan maddeler',
                style: Theme.of(context).textTheme.titleMedium),
            for (final i in bad)
              Card(
                child: ListTile(
                  title: Text('${i['id']}  ${i['text']}',
                      maxLines: 3, overflow: TextOverflow.ellipsis),
                  subtitle: Text((d.notes[i['id']] ?? '').trim().isEmpty
                      ? 'ACIKLAMA YOK'
                      : d.notes[i['id']]!),
                ),
              ),
          ],
          const SizedBox(height: 16),
          for (final b in signatureBlocks) ...[
            Text('${b['label']}',
                style: Theme.of(context).textTheme.titleMedium),
            _sigField('${b['key']}.full_name', 'Adi Soyadi'),
            _sigField('${b['key']}.registry_no', 'Sicil No'),
            const SizedBox(height: 16),
          ],
          FilledButton.icon(
            onPressed: busy ? null : _sharePdf,
            icon: const Icon(Icons.picture_as_pdf),
            label: Text(busy ? 'Hazirlaniyor...' : 'PDF Olustur ve Paylas'),
          ),
          const SizedBox(height: 8),
          const Text(
              'Not: Ekranda parmakla imza sonraki surumde eklenecek. Simdilik PDF ciktisindaki imza kutusu bos kalir, cikti alip imzalayabilirsiniz.',

              style: TextStyle(fontSize: 12)),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
