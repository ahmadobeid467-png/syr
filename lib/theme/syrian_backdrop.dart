import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'syrian_theme.dart';

class SyrianBackdrop extends StatelessWidget {
  const SyrianBackdrop({super.key, this.showSkyline = true, this.showPattern = true});
  final bool showSkyline;
  final bool showPattern;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _BackdropPainter(showSkyline: showSkyline, showPattern: showPattern),
        child: const SizedBox.expand(),
      );
}

class _BackdropPainter extends CustomPainter {
  const _BackdropPainter({required this.showSkyline, required this.showPattern});
  final bool showSkyline;
  final bool showPattern;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [SC.green, SC.deep, SC.ink],
          stops: [0.0, 0.6, 1.0],
        ).createShader(rect),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.topCenter,
          radius: 1.15,
          colors: [SC.goldL.withAlpha(38), Colors.transparent],
        ).createShader(rect),
    );
    if (showPattern) _pattern(canvas, size);
    if (showSkyline) _skyline(canvas, size);
    _corners(canvas, size);
    _frame(canvas, size);
  }

  void _pattern(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = SC.gold.withAlpha(16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const step = 44.0;
    final rows = (size.height / step).ceil();
    final cols = (size.width / step).ceil();
    for (var r = 0; r <= rows; r++) {
      for (var c = 0; c <= cols; c++) {
        final cx = c * step + (r.isOdd ? step / 2 : 0);
        final cy = r * step;
        const d = 13.0;
        final dia = Path()
          ..moveTo(cx, cy - d)
          ..lineTo(cx + d, cy)
          ..lineTo(cx, cy + d)
          ..lineTo(cx - d, cy)
          ..close();
        canvas.drawPath(dia, stroke);
        canvas.drawCircle(Offset(cx, cy), 3.2, stroke);
      }
    }
  }

  void _skyline(Canvas canvas, Size size) {
    final w = size.width;
    final baseY = size.height;
    final h = math.min(size.height * 0.46, 120.0);
    final fill = Paint()..color = SC.ink.withAlpha(150);
    final rim = Paint()
      ..color = SC.gold.withAlpha(70)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawRect(Rect.fromLTWH(0, baseY - h * 0.16, w, h * 0.16), fill);

    final fx = w * 0.04, fw = w * 0.24;
    final ft = baseY - h * 0.60;
    final fort = Path()
      ..moveTo(fx, baseY)
      ..lineTo(fx, ft + h * 0.12)
      ..lineTo(fx + fw * 0.12, ft + h * 0.12)
      ..lineTo(fx + fw * 0.12, ft)
      ..lineTo(fx + fw * 0.30, ft)
      ..lineTo(fx + fw * 0.30, ft + h * 0.08)
      ..lineTo(fx + fw * 0.48, ft + h * 0.08)
      ..lineTo(fx + fw * 0.48, ft - h * 0.06)
      ..lineTo(fx + fw * 0.64, ft - h * 0.06)
      ..lineTo(fx + fw * 0.64, ft + h * 0.10)
      ..lineTo(fx + fw * 0.80, ft + h * 0.10)
      ..lineTo(fx + fw * 0.80, ft)
      ..lineTo(fx + fw, ft)
      ..lineTo(fx + fw, baseY)
      ..close();
    canvas.drawPath(fort, fill);

    final mx = w * 0.70, mw = w * 0.24;
    final mt = baseY - h * 0.54;
    final body = Path()
      ..moveTo(mx, baseY)
      ..lineTo(mx, mt + h * 0.20)
      ..lineTo(mx + mw * 0.26, mt + h * 0.20)
      ..quadraticBezierTo(mx + mw * 0.30, mt, mx + mw * 0.50, mt)
      ..quadraticBezierTo(mx + mw * 0.70, mt, mx + mw * 0.74, mt + h * 0.20)
      ..lineTo(mx + mw, mt + h * 0.20)
      ..lineTo(mx + mw, baseY)
      ..close();
    canvas.drawPath(body, fill);

    final mrx = mx + mw * 0.90;
    final minaret = Path()
      ..moveTo(mrx, baseY)
      ..lineTo(mrx, mt - h * 0.10)
      ..lineTo(mrx + w * 0.012, mt - h * 0.20)
      ..lineTo(mrx + w * 0.024, mt - h * 0.10)
      ..lineTo(mrx + w * 0.024, baseY)
      ..close();
    canvas.drawPath(minaret, fill);
    canvas.drawCircle(Offset(mrx + w * 0.012, mt - h * 0.22), 3.2, rim);

    final dc = w * 0.50;
    final dome = Path()
      ..moveTo(dc - w * 0.07, baseY)
      ..lineTo(dc - w * 0.07, baseY - h * 0.22)
      ..quadraticBezierTo(dc, baseY - h * 0.42, dc + w * 0.07, baseY - h * 0.22)
      ..lineTo(dc + w * 0.07, baseY)
      ..close();
    canvas.drawPath(dome, fill);
  }

  void _corners(Canvas canvas, Size size) {
    final p = Paint()
      ..color = SC.gold.withAlpha(70)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final t = math.min(size.width, size.height) * 0.34;
    _arabesque(canvas, Offset.zero, t, p);
    canvas.save();
    canvas.translate(size.width, 0);
    canvas.scale(-1, 1);
    _arabesque(canvas, Offset.zero, t, p);
    canvas.restore();
  }

  void _arabesque(Canvas canvas, Offset o, double t, Paint p) {
    for (var i = 1; i <= 4; i++) {
      canvas.drawArc(Rect.fromCircle(center: o, radius: t * i / 4), 0, math.pi / 2, false, p);
    }
    for (var i = 0; i <= 4; i++) {
      final a = i * math.pi / 16;
      final path = Path()
        ..moveTo(o.dx, o.dy)
        ..quadraticBezierTo(
          o.dx + math.cos(a + 0.25) * t * 0.62,
          o.dy + math.sin(a + 0.25) * t * 0.62,
          o.dx + math.cos(a) * t,
          o.dy + math.sin(a) * t,
        );
      canvas.drawPath(path, p);
    }
  }

  void _frame(Canvas canvas, Size size) {
    final p = Paint()
      ..color = SC.gold.withAlpha(80)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(8, 8, size.width - 16, size.height - 16),
        const Radius.circular(16),
      ),
      p,
    );
    final inner = Paint()
      ..color = SC.gold.withAlpha(35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(13, 13, size.width - 26, size.height - 26),
        const Radius.circular(12),
      ),
      inner,
    );
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter old) =>
      old.showSkyline != showSkyline || old.showPattern != showPattern;
}

Path _star(Offset c, double r) {
  final p = Path();
  for (var i = 0; i < 10; i++) {
    final rr = i.isEven ? r : r * 0.45;
    final a = -math.pi / 2 + i * math.pi / 5;
    final pt = Offset(c.dx + math.cos(a) * rr, c.dy + math.sin(a) * rr);
    if (i == 0) {
      p.moveTo(pt.dx, pt.dy);
    } else {
      p.lineTo(pt.dx, pt.dy);
    }
  }
  p.close();
  return p;
}

class SyrianCrest extends StatelessWidget {
  const SyrianCrest({super.key, this.width = 100});
  final double width;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        height: width * 0.80,
        child: const CustomPaint(painter: _CrestPainter()),
      );
}

class _CrestPainter extends CustomPainter {
  const _CrestPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final gold = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [SC.goldL, SC.gold, Color(0xFF9C7A1A)],
      ).createShader(Offset.zero & size);

    for (final dx in [0.38, 0.50, 0.62]) {
      canvas.drawPath(_star(Offset(w * dx, h * 0.10), w * 0.034), gold);
    }

    _flag(canvas, w, h, -1);
    _flag(canvas, w, h, 1);

    final cx = w * 0.5;
    final body = Path()
      ..moveTo(cx, h * 0.24)
      ..quadraticBezierTo(cx + w * 0.07, h * 0.40, cx + w * 0.055, h * 0.58)
      ..quadraticBezierTo(cx + w * 0.03, h * 0.70, cx, h * 0.74)
      ..quadraticBezierTo(cx - w * 0.03, h * 0.70, cx - w * 0.055, h * 0.58)
      ..quadraticBezierTo(cx - w * 0.07, h * 0.40, cx, h * 0.24)
      ..close();
    canvas.drawPath(body, gold);

    canvas.drawCircle(Offset(cx, h * 0.24), w * 0.036, gold);
    final beak = Path()
      ..moveTo(cx - w * 0.011, h * 0.265)
      ..lineTo(cx + w * 0.011, h * 0.265)
      ..lineTo(cx, h * 0.31)
      ..close();
    canvas.drawPath(beak, gold);

    for (final dir in [-1, 1]) {
      final wing = Path()
        ..moveTo(cx + dir * w * 0.045, h * 0.42)
        ..quadraticBezierTo(cx + dir * w * 0.24, h * 0.18, cx + dir * w * 0.43, h * 0.30);
      for (var i = 0; i < 4; i++) {
        final nx = cx + dir * w * (0.37 - i * 0.07);
        final ny = h * (0.34 + (i + 1) * 0.085);
        wing.quadraticBezierTo(
          cx + dir * w * (0.44 - i * 0.045),
          h * (0.34 + (i + 0.55) * 0.085),
          nx,
          ny,
        );
      }
      wing
        ..quadraticBezierTo(cx + dir * w * 0.09, h * 0.64, cx + dir * w * 0.05, h * 0.56)
        ..close();
      canvas.drawPath(wing, gold);
    }

    for (var i = 0; i < 5; i++) {
      final a = math.pi / 2 + (i - 2) * 0.20;
      final tx = cx + math.cos(a) * w * 0.11;
      final ty = h * 0.72 + math.sin(a) * h * 0.16;
      final f = Path()
        ..moveTo(cx - w * 0.012, h * 0.68)
        ..lineTo(cx + w * 0.012, h * 0.68)
        ..lineTo(tx, ty)
        ..close();
      canvas.drawPath(f, gold);
    }
  }

  void _flag(Canvas canvas, double w, double h, int dir) {
    final left = dir < 0 ? w * 0.02 : w * 0.72;
    final top = h * 0.16;
    final fw = w * 0.26;
    final fh = h * 0.22;
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, fw, fh),
      const Radius.circular(3),
    ));
    final band = fh / 3;
    canvas.drawRect(Rect.fromLTWH(left, top, fw, band), Paint()..color = const Color(0xFF1F7A3D));
    canvas.drawRect(Rect.fromLTWH(left, top + band, fw, band), Paint()..color = const Color(0xFFF4F1E4));
    canvas.drawRect(Rect.fromLTWH(left, top + band * 2, fw, band), Paint()..color = const Color(0xFF101613));
    final red = Paint()..color = const Color(0xFFC8102E);
    for (var i = 0; i < 3; i++) {
      canvas.drawPath(_star(Offset(left + fw * (0.30 + i * 0.20), top + band * 1.5), fw * 0.05), red);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CrestPainter old) => false;
}

class SyrianHeroHeader extends StatelessWidget {
  const SyrianHeroHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.actions,
  });
  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 224,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const SyrianBackdrop(),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Row(
                  children: [
                    leading ?? const SizedBox(width: 48),
                    const Spacer(),
                    ...?actions,
                    if (actions == null) const SizedBox(width: 48),
                  ],
                ),
                const SyrianCrest(width: 100),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: kArabicFont,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: SC.goldL,
                    height: 1.15,
                  ),
                ),
                if (subtitle != null)
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                    decoration: BoxDecoration(
                      color: SC.ink.withAlpha(120),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: SC.gold.withAlpha(120)),
                    ),
                    child: Text(
                      subtitle!,
                      style: const TextStyle(
                        fontFamily: kArabicFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: SC.goldP,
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
}
