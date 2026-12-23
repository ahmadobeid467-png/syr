import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/hijri.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';
import '../theme/syrian_backdrop.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final now = DateTime.now();
    final p = s.todayTimes;
    final h = s.todayHijri;
    final next = s.nextPrayer(now);
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(backgroundColor: Colors.transparent, 
      body: Column(children: [
        const SyrianHeroHeader(title: 'روزنامة الشام', subtitle: 'تقويم العيد'),
        Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
          SyrianCard(child: Column(children: [
            Row(children: [
              Expanded(child: _DateBlock(top: s.ar('${now.year}'), label: 'ميلادي', day: s.ar('${now.day}'), month: _gm(now.month), color: scheme.primary)),
              Container(width: 1, height: 90, color: dark ? scheme.outline : SC.line),
              Expanded(child: _DateBlock(top: s.ar('${h.year}'), label: 'هجري', day: s.ar('${h.day}'), month: h.monthName, color: scheme.secondary)),
            ]),
            const GoldRule(),
            Text('${HijriDate.days[now.weekday - 1]} — ${s.city.name}', style: TextStyle(fontFamily: kArabicFont, fontSize: 14, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
          ])),
          const SizedBox(height: 12),
          SyrianCard(child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('المتبقي على ${next.name}', style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant)),
              Text(s.fmt(next.time), style: TextStyle(fontFamily: kArabicFont, fontSize: 18, fontWeight: FontWeight.w800, color: scheme.primary)),
            ]),
            const SizedBox(height: 8),
            _Countdown(target: next.time),
          ])),
          const SizedBox(height: 12),
          SyrianCard(child: Column(children: [
            _row(context, 'الفجر', s.fmt(p.fajr), next.name == 'الفجر', Icons.notifications_none_rounded),
            _row(context, 'الشروق', s.fmt(p.sunrise), next.name == 'الشروق', Icons.wb_twilight_rounded),
            _row(context, 'الظهر', s.fmt(p.dhuhr), next.name == 'الظهر', Icons.volume_up_rounded),
            _row(context, 'العصر', s.fmt(p.asr), next.name == 'العصر', Icons.volume_up_rounded),
            _row(context, 'المغرب', s.fmt(p.maghrib), next.name == 'المغرب', Icons.volume_up_rounded),
            _row(context, 'العشاء', s.fmt(p.isha), next.name == 'العشاء', Icons.volume_up_rounded),
          ])),
          const SizedBox(height: 12),
          SyrianCard(child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _night(context, 'منتصف الليل', s.fmt(p.midnight)),
            Container(width: 1, height: 36, color: dark ? scheme.outline : SC.line),
            _night(context, 'الثلث الأخير', s.fmt(p.lastThird)),
          ])),
        ])),
      ]),
    );
  }

  static String _gm(int m) => const ['كانون الثاني','شباط','آذار','نيسان','أيار','حزيران','تموز','آب','أيلول','تشرين الأول','تشرين الثاني','كانون الأول'][m - 1];

  static Widget _row(BuildContext context, String name, String time, bool active, IconData icon) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: active ? scheme.primary.withAlpha(40) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: active ? scheme.primary : scheme.outline.withAlpha(90)),
      ),
      child: Row(children: [
        Icon(icon, color: active ? scheme.primary : scheme.onSurfaceVariant, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(name, style: TextStyle(fontFamily: kArabicFont, fontSize: 16, fontWeight: FontWeight.w700, color: scheme.onSurface))),
        Text(time, style: TextStyle(fontFamily: kArabicFont, fontSize: 21, fontWeight: FontWeight.w800, color: active ? scheme.primary : scheme.onSurface)),
      ]),
    );
  }

  static Widget _night(BuildContext context, String label, String value) {
    final scheme = Theme.of(context).colorScheme;
    return Column(children: [
      Text(label, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
      const SizedBox(height: 4),
      Text(value, style: TextStyle(fontFamily: kArabicFont, fontSize: 19, fontWeight: FontWeight.w800, color: scheme.onSurface)),
    ]);
  }
}

class _DateBlock extends StatelessWidget {
  const _DateBlock({required this.top, required this.label, required this.day, required this.month, required this.color});
  final String top, label, day, month;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(children: [
      Text(top, style: TextStyle(fontFamily: kArabicFont, fontSize: 21, fontWeight: FontWeight.w800, color: scheme.onSurface)),
      Text(label, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
      const SizedBox(height: 4),
      Text(day, style: TextStyle(fontFamily: kArabicFont, fontSize: 38, fontWeight: FontWeight.w800, color: color, height: 1)),
      Text(month, style: TextStyle(fontFamily: kArabicFont, fontSize: 12, color: scheme.onSurfaceVariant)),
    ]);
  }
}

class _Countdown extends StatefulWidget {
  const _Countdown({required this.target});
  final DateTime target;
  @override
  State<_Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<_Countdown> {
  late Timer _t;
  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }
  @override
  void dispose() { _t.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    var d = widget.target.difference(DateTime.now());
    if (d.isNegative) d = Duration.zero;
    final txt = s.ar('${d.inHours.toString().padLeft(2, '0')}:${(d.inMinutes % 60).toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}');
    return Text(txt, style: TextStyle(fontFamily: kArabicFont, fontSize: 42, fontWeight: FontWeight.w800, color: scheme.onSurface, letterSpacing: 2));
  }
}
