part of 'main.dart';

String dg(String s) {
  const a = '٠١٢٣٤٥٦٧٨٩';
  return s.split('').map((c) { final i = a.indexOf(c); return i < 0 ? c : '$i'; }).join();
}

String nf(dynamic v) => v == null ? '—' : v.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ',');

InputDecoration dec(String l) => InputDecoration(labelText: l, border: const OutlineInputBorder());

void snack(BuildContext c, String m) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(m)));

String voiceErr(String code) {
  switch (code) {
    case 'init':
    case 'error_language_not_supported':
    case 'error_language_unavailable':
      return 'التعرف على الكلام بالعربي مش متاح. حدّث تطبيق Google وحمّل اللغة العربية من إعدادات الصوت.';
    case 'error_permission':
      return 'اسمح للتطبيق بالميكروفون من إعدادات الموبايل ثم التطبيقات.';
    case 'error_network':
    case 'error_network_timeout':
    case 'error_server':
      return 'التعرف محتاج إنترنت. أو حمّل حزمة العربية للتعرف بدون إنترنت من إعدادات Google ثم الصوت.';
    case 'error_audio':
    case 'error_busy':
      return 'الميكروفون مشغول أو فيه مشكلة، جرّب تاني.';
    default:
      return '';
  }
}

String fixAr(String t) {
  var s = t.trim();
  final raw = prefs.getString('voice_fix');
  if (raw != null) {
    try {
      (jsonDecode(raw) as Map).forEach((k, v) {
        if ('$k'.isNotEmpty) s = s.replaceAll('$k', '$v');
      });
    } catch (_) {}
  }
  const kw = {'ام سي سي بي': 'MCCB', 'أم سي سي بي': 'MCCB', 'ام سي بي': 'MCB', 'أم سي بي': 'MCB', 'ايه ال سي بي': 'ELCB', 'اي ال سي بي': 'ELCB', 'سي سي تي في': 'CCTV', 'يو بي اس': 'UPS', 'ام دي بي': 'MDB', 'بي في سي': 'PVC', 'ميلي متر': 'مم', 'ملي متر': 'مم', 'ملليمتر': 'مم', 'بعدد': 'بالعدد', 'بالعده': 'بالعدد', 'بالعدة': 'بالعدد', 'بالمتر طولي': 'بالمتر الطولي', 'بالمتر الطولى': 'بالمتر الطولي', 'بامتر': 'بالمتر', 'بالمجموعه': 'بالمجموعة'};
  kw.forEach((k, v) {
    s = s.replaceAll(k, v);
  });
  return s;
}

Future<void> msg(BuildContext c, String m) => showDialog(
    context: c,
    builder: (_) => AlertDialog(content: Text(m), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('تمام'))]));

String nz(String s) => dg(s).replaceAll(RegExp(r'[أإآ]'), 'ا').replaceAll('ة', 'ه').replaceAll('ى', 'ي').replaceAll(RegExp(r'\s+'), ' ').trim();

int colIndex(String ref) {
  var n = 0;
  for (final ch in ref.codeUnits) {
    if (ch >= 65 && ch <= 90) { n = n * 26 + (ch - 64); } else { break; }
  }
  return n - 1;
}

Future<List<List<String>>> readXlsx(String path) async {
  final z = ZipDecoder().decodeBytes(await File(path).readAsBytes());
  String? txt(ArchiveFile? f) => f == null ? null : utf8.decode(f.content as List<int>);
  final ss = <String>[];
  final sst = txt(z.findFile('xl/sharedStrings.xml'));
  if (sst != null) {
    for (final si in XmlDocument.parse(sst).findAllElements('si')) {
      ss.add(si.findAllElements('t').map((t) => t.innerText).join());
    }
  }
  final rows = <List<String>>[];
  final sheets = z.files.where((f) => f.name.startsWith('xl/worksheets/sheet') && f.name.endsWith('.xml')).toList();
  sheets.sort((a, b) => a.name.compareTo(b.name));
  for (final f in sheets) {
    for (final row in XmlDocument.parse(txt(f)!).findAllElements('row')) {
      final cells = <String>[];
      for (final c in row.findElements('c')) {
        final col = colIndex(c.getAttribute('r') ?? '');
        while (cells.length < col) { cells.add(''); }
        final t = c.getAttribute('t');
        final v = c.getElement('v')?.innerText ?? '';
        var val = v;
        if (t == 's') {
          val = ss[int.parse(v)];
        } else if (t == 'inlineStr') {
          val = c.findAllElements('t').map((x) => x.innerText).join();
        }
        cells.add(val);
      }
      rows.add(cells);
    }
  }
  return rows;
}

