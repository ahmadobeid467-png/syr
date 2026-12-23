import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../theme/syrian_theme.dart';

const double kCoverLeft = 0.15;
const double kCoverTop = 0.565;
const double kCoverWidth = 0.40;
const double kCoverHeight = 0.078;
const double kNavHeight = 0.115;
const Color kCoverColor = Color(0xFF0A3A29);

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onTab});
  final ValueChanged<int> onTab;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final size = MediaQuery.of(context).size;
    final next = s.nextPrayer();
    var d = next.time.difference(DateTime.now());
    if (d.isNegative) d = Duration.zero;
    final hh = d.inHours.toString().padLeft(2, '0');
    final mm = (d.inMinutes % 60).toString().padLeft(2, '0');
    final ss = (d.inSeconds % 60).toString().padLeft(2, '0');
    final counter = s.ar('$hh:$mm:$ss');

    return Scaffold(
      backgroundColor: SC.ink,
      body: Stack(fit: StackFit.expand, children: [
        Image.asset('assets/images/hero.png', fit: BoxFit.fill),
        Positioned(
          left: size.width * kCoverLeft,
          top: size.height * kCoverTop,
          width: size.width * kCoverWidth,
          height: size.height * kCoverHeight,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kCoverColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'الوقت المتبقي لصلاة ${next.name}',
                  style: const TextStyle(
                    fontFamily: kArabicFont,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: SC.goldP,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  counter,
                  style: const TextStyle(
                    fontFamily: kArabicFont,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: SC.goldL,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ]),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: size.height * kNavHeight,
          child: Row(children: [
            for (var i = 0; i < 5; i++)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => widget.onTab(i),
                ),
              ),
          ]),
        ),
      ]),
    );
  }
}
