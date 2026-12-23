import 'dart:math' as math;

class Qibla {
  static double bearing(double lat, double lon) {
    const kLat = 21.4225, kLon = 39.8262;
    final dLon = (kLon - lon) * math.pi / 180;
    final p1 = lat * math.pi / 180, p2 = kLat * math.pi / 180;
    final y = math.sin(dLon) * math.cos(p2);
    final x = math.cos(p1) * math.sin(p2) - math.sin(p1) * math.cos(p2) * math.cos(dLon);
    return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
  }
}
