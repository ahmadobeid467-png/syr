import 'poster_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/cities.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';
import '../theme/syrian_backdrop.dart';

class CitiesPage extends StatefulWidget {
  const CitiesPage({super.key});
  @override
  State<CitiesPage> createState() => _CitiesPageState();
}

class _CitiesPageState extends State<CitiesPage> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final list = cities.where((c) => _q.isEmpty || c.name.contains(_q) || c.gov.contains(_q)).toList();
    return Scaffold(backgroundColor: Colors.transparent, body: Column(children: [
      const PosterHeader(title: 'جدول المدن', subtitle: 'مواقيت الصلاة'),
      Padding(padding: const EdgeInsets.all(12), child: TextField(
        onChanged: (v) => setState(() => _q = v),
        style: TextStyle(fontFamily: kArabicFont, color: scheme.onSurface),
        decoration: InputDecoration(
          hintText: 'اسم المدينة...',
          hintStyle: TextStyle(fontFamily: kArabicFont, color: scheme.onSurfaceVariant),
          prefixIcon: Icon(Icons.search_rounded, color: scheme.onSurfaceVariant),
          filled: true, fillColor: scheme.surface.withAlpha(180),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      )),
      Expanded(child: ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 12), itemCount: list.length, itemBuilder: (context, i) {
        final c = list[i];
        final t = s.timesFor(c);
        final sel = c.name == s.city.name;
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            color: sel ? scheme.primary.withAlpha(40) : scheme.surface.withAlpha(120),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: sel ? scheme.primary : scheme.outline, width: sel ? 1.4 : 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => s.setCity(c),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.name, style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface)),
                  Text(c.gov, style: TextStyle(fontFamily: kArabicFont, fontSize: 11, color: scheme.onSurfaceVariant)),
                ])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('الفجر ${s.fmt(t.fajr)}', style: TextStyle(fontFamily: kArabicFont, fontSize: 12, fontWeight: FontWeight.w700, color: scheme.secondary)),
                  Text('المغرب ${s.fmt(t.maghrib)}', style: TextStyle(fontFamily: kArabicFont, fontSize: 12, fontWeight: FontWeight.w700, color: scheme.secondary)),
                ]),
                const SizedBox(width: 8),
                Icon(sel ? Icons.check_circle_rounded : Icons.chevron_left_rounded, color: sel ? scheme.primary : scheme.onSurfaceVariant),
              ]),
            ),
          ),
        );
      })),
    ]));
  }
}
