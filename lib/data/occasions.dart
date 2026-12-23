class Occasion {
  final String title;
  final DateTime date;
  final bool national;
  const Occasion(this.title, this.date, {this.national = false});
}

final occasions = <Occasion>[
  Occasion('رأس السنة الميلادية', DateTime(2026,1,1), national: true),
  Occasion('عيد الميلاد المجيد (الشرقية)', DateTime(2026,1,7)),
  Occasion('عيد الثورة', DateTime(2026,3,8), national: true),
  Occasion('عيد الأم', DateTime(2026,3,21), national: true),
  Occasion('عيد الجلاء', DateTime(2026,4,17), national: true),
  Occasion('عيد العمال', DateTime(2026,5,1), national: true),
  Occasion('عيد الشهداء', DateTime(2026,5,6), national: true),
  Occasion('عيد تحرير', DateTime(2026,10,6), national: true),
  Occasion('عيد النصر', DateTime(2026,12,8), national: true),
  Occasion('عيد الميلاد المجيد', DateTime(2026,12,25)),
  Occasion('رأس السنة الميلادية', DateTime(2027,1,1), national: true),
  Occasion('عيد الميلاد المجيد (الشرقية)', DateTime(2027,1,7)),
  Occasion('عيد الثورة', DateTime(2027,3,8), national: true),
  Occasion('عيد الأم', DateTime(2027,3,21), national: true),
  Occasion('عيد الجلاء', DateTime(2027,4,17), national: true),
  Occasion('عيد العمال', DateTime(2027,5,1), national: true),
  Occasion('عيد الشهداء', DateTime(2027,5,6), national: true),
  Occasion('عيد تحرير', DateTime(2027,10,6), national: true),
  Occasion('عيد النصر', DateTime(2027,12,8), national: true),
  Occasion('عيد الميلاد المجيد', DateTime(2027,12,25)),
];
