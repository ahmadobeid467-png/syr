import 'poster_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/hijri.dart';
import '../data/occasions.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';
import '../theme/syrian_backdrop.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  late DateTime _c;
  @override
  void initState() {
    super.initState();
    final n = DateTime.now();
    _c = DateTime(n.year, n.month, 1);
  }
  void _move(int d) => setState(() => _c = DateTime(_c.year, _c.month + d, 1));

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final today = DateTime.now();
    final days = DateTime(_c.year, _c.month + 1, 0).day;
    final lead = DateTime(_c.year, _c.month, 1).weekday - 1;
    final cells = <Widget>[for (var i = 0; i < lead; i++) const SizedBox()];
    for (var d = 1; d <= days; d++) {
      final date = DateTime(_c.year, _c.month, d);
      final h = HijriDate.fromGregorian(date, adjust: s.hijriAdj);
      final isToday = date.year == today.year && date.month == today.month && date.day == today.day;
      cells.add(Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: isToday ? scheme.primary.withAlpha(45) : null,
          borderRadius: BorderRadius.circular(10),
          border: isToday ? Border.all(color: scheme.primary, width: 1.4) : null,
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(s.ar('$d'), style: TextStyle(fontFamily: kArabicFont, fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface)),
          Text(s.ar('${h.day}'), style: TextStyle(fontFamily: kArabicFont, fontSize: 10, fontWeight: FontWeight.w600, color: scheme.onSurfaceVariant)),
        ]),
      ));
    }
    const wk = ['اثنين','ثلاثاء','أربعاء','خميس','جمعة','سبت','أحد'];
    return Scaffold(backgroundColor: Colors.transparent, body: Column(children: [
      PosterHeader(
        title: 'التقويم',
        subtitle: '${_m(_c.month)} ${s.ar('${_c.year}')}',
        leading: IconButton(icon: const Icon(Icons.chevron_right_rounded), onPressed: () => _move(-1)),
        actions: [IconButton(icon: const Icon(Icons.chevron_left_rounded), onPressed: () => _move(1))],
      ),
      Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
        SyrianCard(padding: const EdgeInsets.all(10), child: Column(children: [
          Row(children: [for (final w in wk) Expanded(child: Center(child: Text(w, style: TextStyle(fontFamily: kArabicFont, fontSize: 11, fontWeight: FontWeight.w700, color: scheme.onSurfaceVariant))))]),
          const SizedBox(height: 6),
          GridView.count(crossAxisCount: 7, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 0.85, children: cells),
        ])),
        const SizedBox(height: 12),
        SyrianCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('المناسبات الوطنية والإسلامية', style: TextStyle(fontFamily: kArabicFont, fontSize: 16, fontWeight: FontWeight.w800, color: scheme.primary)),
          const GoldRule(),
          for (final o in occasions.where((o) => o.date.isAfter(DateTime.now().subtract(const Duration(days: 1)))).take(8))
            Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(children: [
              Icon(o.national ? Icons.flag_rounded : Icons.mosque_rounded, size: 17, color: scheme.secondary),
              const SizedBox(width: 8),
              Expanded(child: Text(o.title, style: TextStyle(fontFamily: kArabicFont, fontSize: 13, fontWeight: FontWeight.w600, color: scheme.onSurface))),
              Text('${s.ar('${o.date.day}')} ${_m(o.date.month)} ${s.ar('${o.date.year}')}', style: TextStyle(fontFamily: kArabicFont, fontSize: 11, color: scheme.onSurfaceVariant)),
            ])),
        ])),
      ])),
    ]));
  }

  static String _m(int m) => const ['كانون الثاني','شباط','آذار','نيسان','أيار','حزيران','تموز','آب','أيلول','تشرين الأول','تشرين الثاني','كانون الأول'][m - 1];
}
