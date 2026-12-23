import 'poster_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/prayer_calculator.dart';
import '../data/cities.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';
import '../theme/syrian_backdrop.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(backgroundColor: Colors.transparent, body: Column(children: [
      const PosterHeader(title: 'الإعدادات', subtitle: 'المدينة والثيم والحساب'),
      Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
        SyrianCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _title(context, 'الثيم'),
          const GoldRule(),
          for (final id in SyrianThemeId.values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => s.setTheme(id),
              leading: _Swatch(id: id),
              title: Text(id.label, style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
              subtitle: Text(id.hint, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
              trailing: Icon(Icons.check_circle_rounded, color: id == s.themeId ? scheme.primary : Colors.transparent),
            ),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('المدينة', style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
            subtitle: Text('${s.city.name} — ${s.city.gov}', style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
            trailing: const Icon(Icons.chevron_left_rounded),
            onTap: () => _pickCity(context, s),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('طريقة الحساب', style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurface)),
            subtitle: Text(s.method.label, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
            trailing: const Icon(Icons.chevron_left_rounded),
            onTap: () => _pickMethod(context, s),
          ),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(children: [
          _spin(context, 'تصحيح هجري', s.hijriAdj, () => s.setHijriAdj(s.hijriAdj - 1), () => s.setHijriAdj(s.hijriAdj + 1), s),
          _spin(context, 'تعديل المواقيت (دقيقة)', s.tune, () => s.setTune(s.tune - 1), () => s.setTune(s.tune + 1), s),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(children: [
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text('نظام 24 ساعة', style: TextStyle(fontFamily: kArabicFont, fontSize: 15, color: scheme.onSurface)),
            value: s.use24h, onChanged: s.setUse24h,
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text('أرقام عربية', style: TextStyle(fontFamily: kArabicFont, fontSize: 15, color: scheme.onSurface)),
            value: s.arabic, onChanged: s.setArabic,
          ),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _title(context, 'حجم الخط'),
          Slider(value: s.scale, min: 0.85, max: 1.3, divisions: 9, onChanged: s.setScale),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(children: [
          _title(context, 'عن التطبيق'),
          const SizedBox(height: 6),
          Text('روزنامة الشام — تقويم العبيد 2026–2027', textAlign: TextAlign.center, style: TextStyle(fontFamily: kArabicFont, fontSize: 13, fontWeight: FontWeight.w600, color: scheme.onSurface)),
          const SizedBox(height: 4),
          Text('مواقيت الصلاة محسوبة محلياً لمدن سوريا.', textAlign: TextAlign.center, style: TextStyle(fontFamily: kArabicFont, fontSize: 11, color: scheme.onSurfaceVariant)),
        ])),
      ])),
    ]));
  }

  static Widget _title(BuildContext context, String t) {
    final scheme = Theme.of(context).colorScheme;
    return Text(t, style: TextStyle(fontFamily: kArabicFont, fontSize: 16, fontWeight: FontWeight.w800, color: scheme.primary));
  }

  static Widget _spin(BuildContext context, String label, int v, VoidCallback dec, VoidCallback inc, AppState s) {
    final scheme = Theme.of(context).colorScheme;
    return Row(children: [
      Expanded(child: Text(label, style: TextStyle(fontFamily: kArabicFont, fontSize: 14, fontWeight: FontWeight.w700, color: scheme.onSurface))),
      IconButton(onPressed: dec, icon: const Icon(Icons.remove_rounded)),
      Text(s.ar('$v'), style: TextStyle(fontFamily: kArabicFont, fontSize: 17, fontWeight: FontWeight.w800, color: scheme.primary)),
      IconButton(onPressed: inc, icon: const Icon(Icons.add_rounded)),
    ]);
  }

  static Future<void> _pickCity(BuildContext context, AppState s) async {
    final c = await showModalBottomSheet<City>(
      context: context,
      isScrollControlled: true,
      builder: (_) => SafeArea(child: ListView(shrinkWrap: true, children: [
        for (final c in cities)
          ListTile(
            title: Text(c.name, style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w700)),
            subtitle: Text(c.gov, style: TextStyle(fontFamily: kArabicFont, fontSize: 12)),
            trailing: Icon(Icons.check_circle_rounded, color: c.name == s.city.name ? Theme.of(context).colorScheme.primary : Colors.transparent),
            onTap: () => Navigator.pop(context, c),
          ),
      ])),
    );
    if (c != null) s.setCity(c);
  }

  static Future<void> _pickMethod(BuildContext context, AppState s) async {
    final m = await showModalBottomSheet<CalcMethod>(
      context: context,
      builder: (_) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
        for (final m in CalcMethod.values)
          ListTile(
            title: Text(m.label, style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w600)),
            trailing: Icon(Icons.check_circle_rounded, color: m == s.method ? Theme.of(context).colorScheme.primary : Colors.transparent),
            onTap: () => Navigator.pop(context, m),
          ),
      ])),
    );
    if (m != null) s.setMethod(m);
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.id});
  final SyrianThemeId id;
  @override
  Widget build(BuildContext context) {
    final colors = switch (id) {
      SyrianThemeId.identity => [SC.cream, SC.deep, SC.gold],
      SyrianThemeId.identityNight => [SC.deep, SC.gold, SC.txt],
      SyrianThemeId.nightGold => [SC.night, SC.goldL, SC.goldP],
    };
    return SizedBox(width: 42, height: 42, child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: SC.gold.withAlpha(140)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Row(children: [for (final c in colors) Expanded(child: ColoredBox(color: c))]),
      ),
    ));
  }
}
