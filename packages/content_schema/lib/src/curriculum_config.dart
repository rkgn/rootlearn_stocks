import 'package:content_schema/src/json_read.dart';

class CurriculumModule {
  const new({
    required this.id,
    required this.phase,
    required this.title,
    required this.lessonCount,
    required this.requiresFnoConfirmation,
  });

  final String id;
  final int phase;
  final String title;
  final int lessonCount;
  final bool requiresFnoConfirmation;
}

class CurriculumConfig {
  const new({required this.modules});

  factory defaults() => const CurriculumConfig(
    modules: <CurriculumModule>[
      CurriculumModule(
        id: 'M1',
        phase: 1,
        title: 'Stock Market Basics for Absolute Beginners',
        lessonCount: 12,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M2',
        phase: 1,
        title: 'Market Mechanics & Order Execution',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M3',
        phase: 1,
        title: 'Reading Price & Candlesticks',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M4',
        phase: 1,
        title: 'Volume & Conviction',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M5',
        phase: 1,
        title: 'Multi-Timeframe Analysis',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M6',
        phase: 1,
        title: 'Market Structure, Support & Resistance',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M7',
        phase: 1,
        title: 'Chart Patterns & Fake-Outs',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M8',
        phase: 1,
        title: 'Core Indicators Without Clutter',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M9',
        phase: 1,
        title: 'Fundamentals I: Reading Financial Statements',
        lessonCount: 6,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M10',
        phase: 1,
        title: 'Fundamentals II: Ratios, Valuation & Red Flags',
        lessonCount: 8,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M11',
        phase: 1,
        title: 'Risk Management & Event Risk',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M12',
        phase: 2,
        title: 'F&O Foundations & Leverage Risk',
        lessonCount: 4,
        requiresFnoConfirmation: true,
      ),
      CurriculumModule(
        id: 'M13',
        phase: 2,
        title: 'Reading the Option Chain',
        lessonCount: 4,
        requiresFnoConfirmation: true,
      ),
      CurriculumModule(
        id: 'M14',
        phase: 2,
        title: 'The Four OI Buildups',
        lessonCount: 4,
        requiresFnoConfirmation: true,
      ),
      CurriculumModule(
        id: 'M15',
        phase: 2,
        title: 'Traps, Scams & Finfluencer Red Flags',
        lessonCount: 4,
        requiresFnoConfirmation: false,
      ),
      CurriculumModule(
        id: 'M16',
        phase: 2,
        title: 'Capstone: Market Replay & Decode the Tip',
        lessonCount: 3,
        requiresFnoConfirmation: false,
      ),
    ],
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    CurriculumConfig fallback,
  ) {
    final raw = json['modules'];
    if (raw is! List || raw.isEmpty) return fallback;
    final modules = <CurriculumModule>[];
    for (final item in raw) {
      final map = read.map(item, 'curriculum.modules');
      final id = read.string(map, 'id', '');
      if (id.isEmpty) continue;
      modules.add(
        CurriculumModule(
          id: id,
          phase: read.integer(map, 'phase', 1, min: 1, max: 2),
          title: read.string(map, 'title', id),
          lessonCount: read.integer(map, 'lessonCount', 0, min: 0, max: 40),
          requiresFnoConfirmation: read.boolean(
            map,
            'requiresFnoConfirmation',
            false,
          ),
        ),
      );
    }
    return modules.isEmpty ? fallback : CurriculumConfig(modules: modules);
  }

  final List<CurriculumModule> modules;

  int get totalLessons =>
      modules.fold<int>(0, (sum, module) => sum + module.lessonCount);
}
