import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/hijri.dart';
import '../core/prayer_calculator.dart';
import '../data/cities.dart';
import '../theme/syrian_theme.dart';

class AppState extends ChangeNotifier {
  AppState(this._prefs) {
    _city = cities.firstWhere((c) => c.name == (_prefs.getString('city') ?? 'دمشق'), orElse: () => cities.first);
    _method = CalcMethod.values.firstWhere((m) => m.name == (_prefs.getString('method') ?? 'mwl'), orElse: () => CalcMethod.mwl);
    _themeId = SyrianThemeId.values.firstWhere((t) => t.name == (_prefs.getString('theme') ?? 'identity'), orElse: () => SyrianThemeId.identity);
    _use24h = _prefs.getBool('use24h') ?? true;
    _arabic = _prefs.getBool('arabic') ?? true;
    _hijriAdj = _prefs.getInt('hijriAdj') ?? 0;
    _tune = _prefs.getInt('tune') ?? 0;
    _scale = _prefs.getDouble('scale') ?? 1.0;
  }

  final SharedPreferences _prefs;
  late City _city;
  late CalcMethod _method;
  late SyrianThemeId _themeId;
  late bool _use24h, _arabic;
  late int _hijriAdj, _tune;
  late double _scale;

  City get city => _city;
  CalcMethod get method => _method;
  SyrianThemeId get themeId => _themeId;
  bool get use24h => _use24h;
  bool get arabic => _arabic;
  int get hijriAdj => _hijriAdj;
  int get tune => _tune;
  double get scale => _scale;
  ThemeData get theme => SyrianTheme.of(_themeId);
  ThemeMode get mode => _themeId.brightness == Brightness.light ? ThemeMode.light : ThemeMode.dark;
  double get tz => DateTime.now().timeZoneOffset.inHours.toDouble();

  PrayerTimes timesFor(City c, {DateTime? date}) => PrayerCalculator.calculate(
      date: date ?? DateTime.now(), lat: c.lat, lon: c.lon, tz: tz, method: _method, tune: _tune);

  PrayerTimes get todayTimes => timesFor(_city);

  HijriDate get todayHijri => HijriDate.fromGregorian(DateTime.now(), adjust: _hijriAdj);

  ({String name, DateTime time}) nextPrayer([DateTime? now]) {
    final t = now ?? DateTime.now();
    final p = todayTimes;
    final list = <(String, DateTime)>[
      ('الفجر', p.fajr), ('الشروق', p.sunrise), ('الظهر', p.dhuhr),
      ('العصر', p.asr), ('المغرب', p.maghrib), ('العشاء', p.isha),
    ];
    for (final e in list) {
      if (e.$2.isAfter(t)) return (name: e.$1, time: e.$2);
    }
    final tm = timesFor(_city, date: DateTime(t.year, t.month, t.day).add(const Duration(days: 1)));
    return (name: 'الفجر', time: tm.fajr);
  }

  String ar(String s) {
    if (!_arabic) return s;
    const map = {'0':'٠','1':'١','2':'٢','3':'٣','4':'٤','5':'٥','6':'٦','7':'٧','8':'٨','9':'٩'};
    return s.split('').map((c) => map[c] ?? c).join();
  }

  String fmt(DateTime t) {
    final m = t.minute.toString().padLeft(2, '0');
    if (_use24h) return ar('${t.hour.toString().padLeft(2, '0')}:$m');
    var h = t.hour % 12;
    if (h == 0) h = 12;
    return ar('$h:$m') + (t.hour < 12 ? ' ص' : ' م');
  }

  void setCity(City c) { _city = c; _prefs.setString('city', c.name); notifyListeners(); }
  void setMethod(CalcMethod m) { _method = m; _prefs.setString('method', m.name); notifyListeners(); }
  void setTheme(SyrianThemeId t) { _themeId = t; _prefs.setString('theme', t.name); notifyListeners(); }
  void setUse24h(bool v) { _use24h = v; _prefs.setBool('use24h', v); notifyListeners(); }
  void setArabic(bool v) { _arabic = v; _prefs.setBool('arabic', v); notifyListeners(); }
  void setHijriAdj(int v) { _hijriAdj = v; _prefs.setInt('hijriAdj', v); notifyListeners(); }
  void setTune(int v) { _tune = v; _prefs.setInt('tune', v); notifyListeners(); }
  void setScale(double v) { _scale = v; _prefs.setDouble('scale', v); notifyListeners(); }
}
