import 'poster_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/qibla.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';
import '../theme/syrian_backdrop.dart';

class TimesPage extends StatelessWidget {
  const TimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final p = s.todayTimes;
    final scheme = Theme.of(context).colorScheme;
    final q = Qibla.bearing(s.city.lat, s.city.lon);
    return Scaffold(backgroundColor: Colors.transparent, body: Column(children: [
      PosterHeader(title: 'مواقيت الصلاة', subtitle: s.city.name),
      Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
        SyrianCard(child: Row(children: [
          Expanded(child: _box(context, 'الفجر', s.fmt(p.fajr))),
          Expanded(child: _box(context, 'الشروق', s.fmt(p.sunrise))),
        ])),
        const SizedBox(height: 10),
        SyrianCard(child: Row(children: [
          Expanded(child: _box(context, 'الظهر', s.fmt(p.dhuhr))),
          Expanded(child: _box(context, 'العصر', s.fmt(p.asr))),
        ])),
        const SizedBox(height: 10),
        SyrianCard(child: Row(children: [
          Expanded(child: _box(context, 'المغرب', s.fmt(p.maghrib))),
          Expanded(child: _box(context, 'العشاء', s.fmt(p.isha))),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(children: [
          Text('بوصلة القبلة', style: TextStyle(fontFamily: kArabicFont, fontSize: 16, fontWeight: FontWeight.w800, color: scheme.primary)),
          const SizedBox(height: 10),
          SizedBox(width: 150, height: 150, child: Stack(alignment: Alignment.center, children: [
            Container(decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: scheme.primary, width: 2.4))),
            Transform.rotate(angle: q * 3.1415926535 / 180, child: Icon(Icons.navigation_rounded, size: 56, color: scheme.primary)),
          ])),
          const SizedBox(height: 8),
          Text('${s.ar('${q.round()}')}°', style: TextStyle(fontFamily: kArabicFont, fontSize: 20, fontWeight: FontWeight.w800, color: scheme.onSurface)),
        ])),
      ])),
    ]));
  }

  static Widget _box(BuildContext context, String label, String value) {
    final scheme = Theme.of(context).colorScheme;
    return Column(children: [
      Text(label, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
      const SizedBox(height: 3),
      Text(value, style: TextStyle(fontFamily: kArabicFont, fontSize: 23, fontWeight: FontWeight.w800, color: scheme.onSurface)),
    ]);
  }
}
