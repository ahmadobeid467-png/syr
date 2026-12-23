import 'package:flutter/material.dart';

const kArabicFont = 'Cairo';

class SC {
  static const ink = Color(0xFF06251A);
  static const deep = Color(0xFF0A3B2A);
  static const green = Color(0xFF0F4B36);
  static const soft = Color(0xFF17614A);
  static const gold = Color(0xFFC9A227);
  static const goldL = Color(0xFFE8C766);
  static const goldP = Color(0xFFF3E2A9);
  static const ivory = Color(0xFFFFFBF0);
  static const cream = Color(0xFFF5EFD8);
  static const creamD = Color(0xFFEDE3C4);
  static const line = Color(0xFFD8C9A0);
  static const red = Color(0xFFC8102E);
  static const night = Color(0xFF04140E);
  static const nightC = Color(0xFF0B2C20);
  static const txt = Color(0xFFF7F1DC);
  static const txtDim = Color(0xFFA9BCAA);
}

enum SyrianThemeId { identity, identityNight, nightGold }

extension SyrianThemeX on SyrianThemeId {
  String get label => switch (this) {
        SyrianThemeId.identity => 'الهوية السورية',
        SyrianThemeId.identityNight => 'ليل سوري',
        SyrianThemeId.nightGold => 'ذهبي ليلي',
      };
  String get hint => switch (this) {
        SyrianThemeId.identity => 'كريمي وأخضر وذهبي — نهار',
        SyrianThemeId.identityNight => 'أخضر داكن وذهبي — ليل',
        SyrianThemeId.nightGold => 'أسود مخضر وذهبي لامع',
      };
  Brightness get brightness =>
      this == SyrianThemeId.identity ? Brightness.light : Brightness.dark;
}

class SyrianTheme {
  static ThemeData of(SyrianThemeId id) {
    switch (id) {
      case SyrianThemeId.identity:
        final s = const ColorScheme.light(
          primary: SC.deep, onPrimary: SC.goldP,
          secondary: SC.gold, onSecondary: SC.deep,
          error: SC.red, onError: Colors.white,
          surface: SC.ivory, onSurface: SC.deep,
        ).copyWith(onSurfaceVariant: SC.soft, outline: SC.line);
        return _b(s, SC.cream, SC.deep, SC.goldL, SC.deep, SC.goldL, SC.txtDim, SC.line);
      case SyrianThemeId.identityNight:
        final s = const ColorScheme.dark(
          primary: SC.gold, onPrimary: SC.deep,
          secondary: SC.goldL, onSecondary: SC.ink,
          error: SC.red, onError: Colors.white,
          surface: SC.green, onSurface: SC.txt,
        ).copyWith(onSurfaceVariant: SC.txtDim, outline: SC.soft);
        return _b(s, SC.ink, SC.ink, SC.goldL, SC.ink, SC.gold, SC.txtDim, SC.soft);
      case SyrianThemeId.nightGold:
        final s = const ColorScheme.dark(
          primary: SC.goldL, onPrimary: SC.night,
          secondary: SC.goldP, onSecondary: SC.night,
          error: SC.red, onError: Colors.white,
          surface: SC.nightC, onSurface: SC.txt,
        ).copyWith(onSurfaceVariant: SC.goldP, outline: SC.gold);
        return _b(s, SC.night, SC.night, SC.goldL, SC.nightC, SC.goldL, SC.goldP, SC.soft);
    }
  }

  static ThemeData _b(ColorScheme s, Color bg, Color appBg, Color appFg,
      Color navBg, Color navSel, Color navUn, Color div) {
    return ThemeData(
      useMaterial3: true, brightness: s.brightness, colorScheme: s,
      scaffoldBackgroundColor: bg, fontFamily: kArabicFont,
      appBarTheme: AppBarTheme(backgroundColor: appBg, foregroundColor: appFg, elevation: 0, centerTitle: true),
      dividerTheme: DividerThemeData(color: div, thickness: 1, space: 1),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: navBg, selectedItemColor: navSel, unselectedItemColor: navUn,
        type: BottomNavigationBarType.fixed, elevation: 0,
        selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
      ),
    );
  }
}

class SyrianCard extends StatelessWidget {
  const SyrianCard({super.key, required this.child, this.padding = const EdgeInsets.all(14)});
  final Widget child;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: dark ? [SC.nightC, SC.deep] : [SC.ivory, SC.cream, SC.creamD],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: dark ? SC.gold.withAlpha(120) : SC.line, width: 1.2),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(dark ? 90 : 28), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }
}

class GoldRule extends StatelessWidget {
  const GoldRule({super.key, this.margin = const EdgeInsets.symmetric(vertical: 8)});
  final EdgeInsetsGeometry margin;
  @override
  Widget build(BuildContext context) => Container(
        height: 1.5, margin: margin,
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [SC.gold, SC.goldL, SC.gold])),
      );
}

class SyrianHeader extends StatelessWidget {
  const SyrianHeader({super.key, required this.title, this.subtitle, this.leading, this.actions});
  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [SC.green, SC.deep, SC.ink],
      )),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        AppBar(
          backgroundColor: Colors.transparent, elevation: 0,
          leading: leading, actions: actions,
          title: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(title, style: const TextStyle(fontFamily: kArabicFont, fontSize: 20, fontWeight: FontWeight.w800, color: SC.goldL)),
            if (subtitle != null) Text(subtitle!, style: const TextStyle(fontFamily: kArabicFont, fontSize: 12, fontWeight: FontWeight.w600, color: SC.txtDim)),
          ]),
        ),
        const GoldRule(margin: EdgeInsets.zero),
      ]),
    );
  }
}
