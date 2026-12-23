import 'package:flutter/material.dart';
import '../theme/syrian_theme.dart';

class PosterHeader extends StatelessWidget {
  const PosterHeader({super.key, this.title, this.subtitle, this.leading, this.actions});
  final String? title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;

  bool get _brand => title == 'روزنامة السورية' || title == 'روزنامة الشام';

  @override
  Widget build(BuildContext context) {
    final showBar = (title != null && !_brand) || subtitle != null;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Stack(children: [
        SizedBox(
          width: double.infinity,
          child: Image.asset('assets/images/hero_header.png',
              fit: BoxFit.fitWidth, alignment: Alignment.topCenter),
        ),
        if (leading != null) Positioned(top: 8, right: 10, child: leading!),
        if (actions != null && actions!.isNotEmpty)
          Positioned(top: 8, left: 10, child: Row(children: [...actions!])),
      ]),
      if (showBar)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: const BoxDecoration(
            color: SC.deep,
            border: Border(
              top: BorderSide(color: SC.gold, width: 1.2),
              bottom: BorderSide(color: SC.gold, width: 1.6),
            ),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (title != null && !_brand)
              Text(title!, style: const TextStyle(
                fontFamily: kArabicFont, fontSize: 18,
                fontWeight: FontWeight.w800, color: SC.goldL)),
            if (subtitle != null)
              Text(subtitle!, style: const TextStyle(
                fontFamily: kArabicFont, fontSize: 12,
                fontWeight: FontWeight.w600, color: SC.goldP)),
          ]),
        ),
    ]);
  }
}
