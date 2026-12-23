import 'dart:math' as math;

enum CalcMethod { mwl, egyptian, karachi, ummAlQura, isna }

extension CalcMethodX on CalcMethod {
  String get label => switch (this) {
        CalcMethod.mwl => 'رابطة العالم الإسلامي',
        CalcMethod.egyptian => 'الهيئة المصرية',
        CalcMethod.karachi => 'جامعة كراتشي',
        CalcMethod.ummAlQura => 'أم القرى',
        CalcMethod.isna => 'أمريكا الشمالية (ISNA)',
      };
}

class PrayerTimes {
  final DateTime fajr, sunrise, dhuhr, asr, maghrib, isha, midnight, lastThird;
  const PrayerTimes({
    required this.fajr, required this.sunrise, required this.dhuhr,
    required this.asr, required this.maghrib, required this.isha,
    required this.midnight, required this.lastThird,
  });
}

class PrayerCalculator {
  static double _r(double d) => d * math.pi / 180;
  static double _d(double r) => r * 180 / math.pi;
  static double _sin(double x) => math.sin(_r(x));
  static double _cos(double x) => math.cos(_r(x));
  static double _tan(double x) => math.tan(_r(x));
  static double _asin(double x) => _d(math.asin(x.clamp(-1.0, 1.0)));
  static double _acos(double x) => _d(math.acos(x.clamp(-1.0, 1.0)));

  static double _fix(double a, double b) {
    var v = a - b * (a / b).floorToDouble();
    return v < 0 ? v + b : v;
  }

  static ({double f, double? isha, int? ishaMin}) _params(CalcMethod m) => switch (m) {
        CalcMethod.mwl => (f: 18.0, isha: 17.0, ishaMin: null),
        CalcMethod.egyptian => (f: 19.5, isha: 17.5, ishaMin: null),
        CalcMethod.karachi => (f: 18.0, isha: 18.0, ishaMin: null),
        CalcMethod.ummAlQura => (f: 18.5, isha: null, ishaMin: 90),
        CalcMethod.isna => (f: 15.0, isha: 15.0, ishaMin: null),
      };

  static PrayerTimes calculate({
    required DateTime date, required double lat, required double lon,
    required double tz, required CalcMethod method, int tune = 0,
  }) {
    final p = _params(method);
    final jd = _julian(date) - lon / 360;
    final d = jd - 2451545.0;
    final g = _fix(357.529 + 0.98560028 * d, 360);
    final q = _fix(280.459 + 0.98564736 * d, 360);
    final l = _fix(q + 1.915 * _sin(g) + 0.02 * _sin(2 * g), 360);
    final e = 23.439 - 0.00000036 * d;
    final decl = _asin(_sin(e) * _sin(l));
    final ra = _d(math.atan2(_cos(e) * _sin(l), _cos(l))) / 15;
    final eqt = q / 15 - _fix(ra, 24);
    final mid = _fix(12 - eqt - lon / 15 + tz, 24);

    double h(double alt) {
      final c = (_sin(alt) - _sin(lat) * _sin(decl)) / (_cos(lat) * _cos(decl));
      return _acos(c) / 15;
    }

    final rise = _safe(h(-0.833), 1.0);
    final fajr = _safe(h(-p.f), 1.5);
    final asrAng = _d(math.atan(1 / (1 + _tan((lat - decl).abs()))));
    final asr = _safe(h(asrAng), 2.5);
    final isha = p.ishaMin != null ? 1.5 : _safe(h(-p.isha!), 1.5);

    final f = _at(mid - fajr, date);
    final sr = _at(mid - rise, date);
    final dh = _at(mid, date);
    final as = _at(mid + asr, date);
    final mg = _at(mid + rise, date);
    final ishaT = p.ishaMin != null ? mg.add(Duration(minutes: p.ishaMin!)) : _at(mid + isha, date);
    final night = sr.add(const Duration(days: 1)).difference(mg);
    final t = Duration(minutes: tune);
    return PrayerTimes(
      fajr: f.add(t), sunrise: sr.add(t), dhuhr: dh.add(t),
      asr: as.add(t), maghrib: mg.add(t), isha: ishaT.add(t),
      midnight: mg.add(Duration(minutes: (night.inMinutes * 0.5).round())),
      lastThird: mg.add(Duration(minutes: (night.inMinutes * 2 / 3).round())),
    );
  }

  static double _safe(double v, double fb) => (v.isNaN || v.isInfinite || v <= 0) ? fb : v;

  static double _julian(DateTime d) {
    var y = d.year, m = d.month;
    if (m <= 2) { y -= 1; m += 12; }
    final a = y ~/ 100;
    final b = 2 - a + a ~/ 4;
    return (365.25 * (y + 4716)).floorToDouble() + (30.6001 * (m + 1)).floorToDouble() + d.day + b - 1524.5;
  }

  static DateTime _at(double hours, DateTime day) {
    final mins = (_fix(hours, 24) * 60).round();
    return DateTime(day.year, day.month, day.day).add(Duration(minutes: mins));
  }
}
