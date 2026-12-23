import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'state/app_state.dart';
import 'theme/syrian_backdrop.dart';
import 'theme/syrian_theme.dart';
import 'ui/calendar_page.dart';
import 'ui/cities_page.dart';
import 'ui/home_page.dart';
import 'ui/settings_page.dart';
import 'ui/times_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
  ));
  final prefs = await SharedPreferences.getInstance();
  runApp(SyrianApp(prefs: prefs));
}

class SyrianApp extends StatelessWidget {
  const SyrianApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => AppState(prefs),
        child: Consumer<AppState>(builder: (context, s, _) => MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: s.theme, darkTheme: s.theme, themeMode: s.mode,
              locale: const Locale('ar', 'SY'),
              supportedLocales: const [Locale('ar', 'SY')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(s.scale)),
                child: Directionality(textDirection: TextDirection.rtl, child: child!),
              ),
              home: const Root(),
            )),
      );
}

class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(onTab: (i) => setState(() => _i = i)),
      const CalendarPage(),
      const TimesPage(),
      const CitiesPage(),
      const SettingsPage(),
    ];
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(children: [
        const Positioned.fill(child: SyrianBackdrop(showSkyline: false)),
        IndexedStack(index: _i, children: pages),
      ]),
      bottomNavigationBar: _i == 0
          ? null
          : BottomNavigationBar(
              currentIndex: _i,
              onTap: (v) => setState(() => _i = v),
              type: BottomNavigationBarType.fixed,
              backgroundColor: SC.deep,
              selectedItemColor: SC.goldL,
              unselectedItemColor: SC.goldP.withAlpha(180),
              selectedLabelStyle: const TextStyle(
                fontFamily: kArabicFont, fontSize: 11, fontWeight: FontWeight.w700),
              unselectedLabelStyle: const TextStyle(
                fontFamily: kArabicFont, fontSize: 11),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
                BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded), label: 'التقويم'),
                BottomNavigationBarItem(icon: Icon(Icons.mosque_rounded), label: 'مواقيت الصلاة'),
                BottomNavigationBarItem(icon: Icon(Icons.location_on_rounded), label: 'جدول المدن'),
                BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'الإعدادات'),
              ],
            ),
    );
  }
}
