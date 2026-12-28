/// A validation problem in bundled lesson JSON.
class ContentIssue {
  const new({required this.path, required this.message});

  final String path;
  final String message;

  @override
  String toString() => '$path: $message';
}

class LessonCard {
  const new({
    required this.id,
    required this.kind,
    required this.kicker,
    required this.title,
    this.body,
    this.seed,
    this.candle,
    this.bullets = const <LessonBullet>[],
  });

  final String id;
  final String kind;
  final String kicker;
  final String title;
  final String? body;
  final int? seed;
  final DrillCandle? candle;
  final List<LessonBullet> bullets;
}

class LessonBullet {
  const new({required this.title, required this.detail});

  final String title;
  final String detail;
}

class DrillCandle {
  const new({
    required this.open,
    required this.high,
    required this.low,
    required this.close,
  });

  final double open;
  final double high;
  final double low;
  final double close;
}

class LessonDrill {
  const new({
    required this.id,
    required this.type,
    required this.prompt,
    required this.why,
    this.target,
    this.options = const <String>[],
    this.correctIndex,
    this.visual,
    this.strip,
    this.candle,
    this.answerLabel,
    this.candles = const <DrillCandle>[],
    this.tolerance = 0,
    this.categories = const <String>[],
    this.sortItems = const <SortItem>[],
    this.passThreshold,
    this.mode,
    this.buyPrice,
    this.sellPrice,
    this.quantity,
    this.chargeScheduleId,
    this.ask,
    this.tolerancePct,
    this.holdingShares,
    this.holdingPrice,
    this.holdingSymbol,
    this.eventKind,
    this.eventFrom,
    this.eventTo,
    this.dividendPerShare,
    this.expectedShares,
    this.expectedPrice,
    this.expectedValue,
    this.priceTolerancePct,
  });

  final String id;
  final String type;
  final String prompt;
  final String why;
  final String? target;
  final List<String> options;
  final int? correctIndex;
  final String? visual;
  final String? strip;
  final DrillCandle? candle;
  final String? answerLabel;
  final List<DrillCandle> candles;
  final int tolerance;
  final List<String> categories;
  final List<SortItem> sortItems;
  final int? passThreshold;
  final String? mode;
  final double? buyPrice;
  final double? sellPrice;
  final int? quantity;
  final String? chargeScheduleId;
  final String? ask;
  final double? tolerancePct;
  final int? holdingShares;
  final double? holdingPrice;
  final String? holdingSymbol;
  final String? eventKind;
  final int? eventFrom;
  final int? eventTo;
  final double? dividendPerShare;
  final int? expectedShares;
  final double? expectedPrice;
  final double? expectedValue;
  final double? priceTolerancePct;
}

class SortItem {
  const new({required this.id, required this.text, required this.category});

  final String id;
  final String text;
  final String category;
}

class MasteryQuestion {
  const new({
    required this.id,
    required this.prompt,
    required this.why,
    required this.options,
    required this.correctIndex,
    this.visual,
    this.strip,
    this.answerLabel,
  });

  final String id;
  final String prompt;
  final String why;
  final List<String> options;
  final int correctIndex;
  final String? visual;
  final String? strip;
  final String? answerLabel;
}

class LessonContent {
  const new({
    required this.id,
    required this.moduleId,
    required this.index,
    required this.title,
    required this.outcome,
    required this.cards,
    required this.drills,
  });

  final String id;
  final String moduleId;
  final int index;
  final String title;
  final String outcome;
  final List<LessonCard> cards;
  final List<LessonDrill> drills;

  int get stepCount => cards.length + drills.length;
}

class ModulePack {
  const new({
    required this.moduleId,
    required this.title,
    required this.lessonCount,
    required this.lessons,
    this.mastery = const <MasteryQuestion>[],
    this.masteryPass,
    this.storyBeat,
    this.outcome,
  });

  final String moduleId;
  final String title;
  final int lessonCount;
  final List<LessonContent> lessons;
  final List<MasteryQuestion> mastery;
  final int? masteryPass;
  final String? storyBeat;
  final String? outcome;

  int get passScore {
    final explicit = masteryPass;
    if (explicit != null) return explicit;
    if (mastery.length == 6) return 5;
    if (mastery.isEmpty) return 0;
    return (mastery.length * 0.8).round();
  }
}

class CurriculumIndex {
  const new({required this.modules});

  final List<CurriculumIndexModule> modules;

  int get totalLessons =>
      modules.fold<int>(0, (sum, module) => sum + module.lessonCount);
}

class CurriculumIndexModule {
  const new({
    required this.id,
    required this.title,
    required this.lessonCount,
    required this.lessonIds,
    this.lessonTitles = const <String>[],
  });

  final String id;
  final String title;
  final int lessonCount;
  final List<String> lessonIds;
  final List<String> lessonTitles;
}

const _cardKinds = <String>{
  'sessionBuilder',
  'tapParts',
  'momentum',
  'reversal',
  'context',
  'concept',
  'orderFlow',
};

const _drillTypes = <String>{
  'TAP_PART',
  'CHOICE',
  'TAP_CANDLE',
  'TAP_CHART',
  'TAP_PATTERN',
  'PREDICT_REPLAY',
  'CONCEPT_SORT',
  'CHARGES_CALCULATOR',
  'CORPORATE_ACTION_SIM',
};

/// Parses and validates one module pack. Invalid packs return issues and no pack.
({ModulePack? pack, List<ContentIssue> issues}) parseModulePack(
  Map<String, Object?> json,
) {
  final issues = <ContentIssue>[];
  final moduleId = _string(json['moduleId']);
  final title = _string(json['title']);
  final lessonCount = _int(json['lessonCount']);
  if (moduleId == null) {
    issues.add(const ContentIssue(path: 'moduleId', message: 'required'));
  }
  if (title == null) {
    issues.add(const ContentIssue(path: 'title', message: 'required'));
  }
  if (lessonCount == null || lessonCount < 1) {
    issues.add(
      const ContentIssue(path: 'lessonCount', message: 'must be >= 1'),
    );
  }
  final rawLessons = json['lessons'];
  if (rawLessons is! List || rawLessons.isEmpty) {
    issues.add(const ContentIssue(path: 'lessons', message: 'required'));
    return (pack: null, issues: issues);
  }
  final lessons = <LessonContent>[];
  final ids = <String>{};
  for (var i = 0; i < rawLessons.length; i++) {
    final lesson = _parseLesson(
      rawLessons[i],
      'lessons[$i]',
      moduleId ?? '',
      issues,
    );
    if (lesson == null) continue;
    if (!ids.add(lesson.id)) {
      issues.add(ContentIssue(path: lesson.id, message: 'duplicate lesson id'));
    }
    lessons.add(lesson);
  }
  if (lessonCount != null && lessons.length > lessonCount) {
    issues.add(
      ContentIssue(
        path: 'lessons',
        message: 'pack has more lessons than lessonCount $lessonCount',
      ),
    );
  }
  final mastery = <MasteryQuestion>[];
  final rawMastery = json['mastery'];
  if (rawMastery != null) {
    if (rawMastery is! List) {
      issues.add(
        const ContentIssue(path: 'mastery', message: 'expected a list'),
      );
    } else {
      for (var i = 0; i < rawMastery.length; i++) {
        final question = _parseMastery(rawMastery[i], 'mastery[$i]', issues);
        if (question != null) mastery.add(question);
      }
    }
  }
  if (issues.isNotEmpty ||
      moduleId == null ||
      title == null ||
      lessonCount == null) {
    return (pack: null, issues: issues);
  }
  return (
    pack: ModulePack(
      moduleId: moduleId,
      title: title,
      lessonCount: lessonCount,
      lessons: lessons,
      mastery: mastery,
      masteryPass: _int(json['masteryPass']),
      storyBeat: _string(json['storyBeat']),
      outcome: _string(json['outcome']),
    ),
    issues: issues,
  );
}

MasteryQuestion? _parseMastery(
  Object? raw,
  String path,
  List<ContentIssue> issues,
) {
  if (raw is! Map) {
    issues.add(ContentIssue(path: path, message: 'expected an object'));
    return null;
  }
  final json = raw.map((key, value) => MapEntry(key.toString(), value));
  final id = _string(json['id']);
  final prompt = _string(json['prompt']);
  final why = _string(json['why']);
  final correct = _int(json['correctIndex']);
  final options = <String>[];
  final rawOptions = json['options'];
  if (rawOptions is List) {
    for (final option in rawOptions) {
      if (option is String) options.add(option);
    }
  }
  if (id == null || prompt == null || why == null) {
    issues.add(
      ContentIssue(path: path, message: 'id, prompt and why are required'),
    );
    return null;
  }
  if (correct == null || correct < 0 || correct >= options.length) {
    issues.add(
      ContentIssue(
        path: '$path.correctIndex',
        message: 'must point at an option',
      ),
    );
    return null;
  }
  return MasteryQuestion(
    id: id,
    prompt: prompt,
    why: why,
    options: options,
    correctIndex: correct,
    visual: _string(json['visual']),
    strip: _string(json['strip']),
    answerLabel: _string(json['answerLabel']),
  );
}

({CurriculumIndex? index, List<ContentIssue> issues}) parseCurriculumIndex(
  Map<String, Object?> json,
) {
  final issues = <ContentIssue>[];
  final raw = json['modules'];
  if (raw is! List || raw.isEmpty) {
    return (
      index: null,
      issues: [const ContentIssue(path: 'modules', message: 'required')],
    );
  }
  final modules = <CurriculumIndexModule>[];
  for (var i = 0; i < raw.length; i++) {
    final item = raw[i];
    if (item is! Map) {
      issues.add(
        ContentIssue(path: 'modules[$i]', message: 'expected an object'),
      );
      continue;
    }
    final map = item.map((key, value) => MapEntry(key.toString(), value));
    final id = _string(map['id']);
    final title = _string(map['title']);
    final count = _int(map['lessonCount']);
    final lessonIds = <String>[];
    final lessonTitles = <String>[];
    final rawIds = map['lessonIds'];
    if (rawIds is List) {
      for (final idValue in rawIds) {
        if (idValue is String) lessonIds.add(idValue);
      }
    }
    final rawLessons = map['lessons'];
    if (rawLessons is List) {
      for (final lesson in rawLessons) {
        if (lesson is! Map) continue;
        final lessonMap = lesson.map(
          (key, value) => MapEntry(key.toString(), value),
        );
        final lessonId = _string(lessonMap['id']);
        final lessonTitle = _string(lessonMap['title']);
        if (lessonId != null && !lessonIds.contains(lessonId)) {
          lessonIds.add(lessonId);
        }
        if (lessonTitle != null) lessonTitles.add(lessonTitle);
      }
    }
    if (id == null || title == null || count == null) {
      issues.add(
        ContentIssue(
          path: 'modules[$i]',
          message: 'id, title and lessonCount are required',
        ),
      );
      continue;
    }
    if (lessonIds.length > count) {
      issues.add(
        ContentIssue(
          path: 'modules[$i].lessonIds',
          message: 'more ids than lessonCount',
        ),
      );
    }
    modules.add(
      CurriculumIndexModule(
        id: id,
        title: title,
        lessonCount: count,
        lessonIds: lessonIds,
        lessonTitles: lessonTitles,
      ),
    );
  }
  final index = CurriculumIndex(modules: modules);
  if (index.totalLessons != 77) {
    issues.add(
      ContentIssue(
        path: 'modules',
        message: 'lesson counts must total 77, got ${index.totalLessons}',
      ),
    );
  }
  if (issues.isNotEmpty) return (index: null, issues: issues);
  return (index: index, issues: issues);
}

LessonContent? _parseLesson(
  Object? raw,
  String path,
  String moduleId,
  List<ContentIssue> issues,
) {
  if (raw is! Map) {
    issues.add(ContentIssue(path: path, message: 'expected an object'));
    return null;
  }
  final json = raw.map((key, value) => MapEntry(key.toString(), value));
  final id = _string(json['id']);
  final title = _string(json['title']);
  final outcome = _string(json['outcome']);
  final index = _int(json['index']);
  if (id == null || title == null || outcome == null || index == null) {
    issues.add(
      ContentIssue(
        path: path,
        message: 'id, index, title and outcome are required',
      ),
    );
    return null;
  }
  final cards = <LessonCard>[];
  final rawCards = json['cards'];
  if (rawCards is! List || rawCards.isEmpty) {
    issues.add(
      ContentIssue(
        path: '$path.cards',
        message: 'at least one card is required',
      ),
    );
  } else {
    for (var i = 0; i < rawCards.length; i++) {
      final card = _parseCard(rawCards[i], '$path.cards[$i]', issues);
      if (card != null) cards.add(card);
    }
  }
  final drills = <LessonDrill>[];
  final rawDrills = json['drills'];
  if (rawDrills is! List || rawDrills.isEmpty) {
    issues.add(
      ContentIssue(
        path: '$path.drills',
        message: 'at least one drill is required',
      ),
    );
  } else {
    for (var i = 0; i < rawDrills.length; i++) {
      final drill = _parseDrill(rawDrills[i], '$path.drills[$i]', issues);
      if (drill != null) drills.add(drill);
    }
  }
  if (cards.isEmpty || drills.isEmpty) return null;
  return LessonContent(
    id: id,
    moduleId: _string(json['moduleId']) ?? moduleId,
    index: index,
    title: title,
    outcome: outcome,
    cards: cards,
    drills: drills,
  );
}

LessonCard? _parseCard(Object? raw, String path, List<ContentIssue> issues) {
  if (raw is! Map) {
    issues.add(ContentIssue(path: path, message: 'expected an object'));
    return null;
  }
  final json = raw.map((key, value) => MapEntry(key.toString(), value));
  final id = _string(json['id']);
  final kind = _string(json['kind']);
  final kicker = _string(json['kicker']);
  final title = _string(json['title']);
  if (id == null || kind == null || kicker == null || title == null) {
    issues.add(
      ContentIssue(
        path: path,
        message: 'id, kind, kicker and title are required',
      ),
    );
    return null;
  }
  if (!_cardKinds.contains(kind)) {
    issues.add(
      ContentIssue(path: '$path.kind', message: 'unknown card kind $kind'),
    );
    return null;
  }
  final bullets = <LessonBullet>[];
  final rawBullets = json['bullets'];
  if (rawBullets is List) {
    for (final bullet in rawBullets) {
      if (bullet is! Map) continue;
      final map = bullet.map((key, value) => MapEntry(key.toString(), value));
      final bulletTitle = _string(map['title']);
      final detail = _string(map['detail']);
      if (bulletTitle != null && detail != null) {
        bullets.add(LessonBullet(title: bulletTitle, detail: detail));
      }
    }
  }
  return LessonCard(
    id: id,
    kind: kind,
    kicker: kicker,
    title: title,
    body: _string(json['body']),
    seed: _int(json['seed']),
    candle: _parseCandle(json['candle'], '$path.candle', issues),
    bullets: bullets,
  );
}

DrillCandle? _parseCandle(Object? raw, String path, List<ContentIssue> issues) {
  if (raw == null) return null;
  if (raw is! Map) {
    issues.add(ContentIssue(path: path, message: 'expected an object'));
    return null;
  }
  final map = raw.map((key, value) => MapEntry(key.toString(), value));
  final open = _double(map['open']);
  final high = _double(map['high']);
  final low = _double(map['low']);
  final close = _double(map['close']);
  if (open == null || high == null || low == null || close == null) {
    issues.add(ContentIssue(path: path, message: 'OHLC values are required'));
    return null;
  }
  if (high < open || high < close || low > open || low > close) {
    issues.add(ContentIssue(path: path, message: 'OHLC invariants failed'));
    return null;
  }
  return DrillCandle(open: open, high: high, low: low, close: close);
}

LessonDrill? _parseDrill(Object? raw, String path, List<ContentIssue> issues) {
  if (raw is! Map) {
    issues.add(ContentIssue(path: path, message: 'expected an object'));
    return null;
  }
  final json = raw.map((key, value) => MapEntry(key.toString(), value));
  final id = _string(json['id']);
  final type = _string(json['type']);
  final prompt = _string(json['prompt']);
  final why = _string(json['why']);
  if (id == null || type == null || prompt == null || why == null) {
    issues.add(
      ContentIssue(
        path: path,
        message: 'id, type, prompt and why are required',
      ),
    );
    return null;
  }
  if (!_drillTypes.contains(type)) {
    issues.add(
      ContentIssue(path: '$path.type', message: 'unknown drill type $type'),
    );
    return null;
  }
  final options = <String>[];
  final rawOptions = json['options'];
  if (rawOptions is List) {
    for (final option in rawOptions) {
      if (option is String) options.add(option);
    }
  }
  final correct = _int(json['correctIndex']);
  final target = _string(json['target']);
  if (type == 'TAP_PART' &&
      target != 'upper' &&
      target != 'body' &&
      target != 'lower') {
    issues.add(
      ContentIssue(
        path: '$path.target',
        message: 'must be upper, body or lower',
      ),
    );
  }
  if ((type == 'CHOICE' || type == 'TAP_CANDLE') &&
      (correct == null || correct < 0 || correct >= options.length)) {
    issues.add(
      ContentIssue(
        path: '$path.correctIndex',
        message: 'must point at an option',
      ),
    );
  }
  final categories = <String>[];
  final rawCategories = json['categories'];
  if (rawCategories is List) {
    for (final category in rawCategories) {
      if (category is String) categories.add(category);
    }
  }
  final sortItems = <SortItem>[];
  final rawItems = json['items'];
  if (rawItems is List) {
    for (final item in rawItems) {
      if (item is! Map) continue;
      final map = item.map((key, value) => MapEntry(key.toString(), value));
      final itemId = _string(map['id']);
      final text = _string(map['text']);
      final category = _string(map['category']);
      if (itemId != null && text != null && category != null) {
        sortItems.add(SortItem(id: itemId, text: text, category: category));
      }
    }
  }
  if (type == 'CONCEPT_SORT' && (categories.isEmpty || sortItems.isEmpty)) {
    issues.add(
      ContentIssue(
        path: path,
        message: 'CONCEPT_SORT needs categories and items',
      ),
    );
  }
  final mode = _string(json['mode']);
  final buyPrice = _double(json['buyPrice']);
  final quantity = _int(json['quantity']);
  final ask = _string(json['ask']);
  if (type == 'CHARGES_CALCULATOR' &&
      (mode == null || buyPrice == null || quantity == null || ask == null)) {
    issues.add(
      ContentIssue(
        path: path,
        message: 'CHARGES_CALCULATOR needs mode, buyPrice, quantity and ask',
      ),
    );
  }
  final holding = json['holding'];
  int? holdingShares;
  double? holdingPrice;
  String? holdingSymbol;
  if (holding is Map) {
    final map = holding.map((key, value) => MapEntry(key.toString(), value));
    holdingShares = _int(map['shares']);
    holdingPrice = _double(map['price']);
    holdingSymbol = _string(map['symbol']);
  }
  final event = json['event'];
  String? eventKind;
  int? eventFrom;
  int? eventTo;
  double? dividendPerShare;
  if (event is Map) {
    final map = event.map((key, value) => MapEntry(key.toString(), value));
    eventKind = _string(map['kind']);
    eventFrom = _int(map['from']);
    eventTo = _int(map['to']);
    dividendPerShare = _double(map['perShare']);
  }
  final grading = json['grading'];
  int? expectedShares;
  double? expectedPrice;
  double? expectedValue;
  double? priceTolerancePct;
  double? tolerancePct;
  int? passThreshold;
  if (grading is Map) {
    final map = grading.map((key, value) => MapEntry(key.toString(), value));
    expectedShares = _int(map['expectedShares']);
    expectedPrice = _double(map['expectedPrice']);
    expectedValue = _double(map['expectedValue']);
    priceTolerancePct = _double(map['priceTolerancePct']);
    tolerancePct = _double(map['tolerancePct']);
    passThreshold = _int(map['passThreshold']);
  }
  if (type == 'CORPORATE_ACTION_SIM' &&
      (holdingShares == null ||
          holdingPrice == null ||
          eventKind == null ||
          expectedShares == null ||
          expectedPrice == null ||
          expectedValue == null)) {
    issues.add(
      ContentIssue(
        path: path,
        message:
            'CORPORATE_ACTION_SIM needs holding, event and expected values',
      ),
    );
  }
  final candles = <DrillCandle>[];
  final rawCandles = json['candles'];
  if (rawCandles is List) {
    for (var i = 0; i < rawCandles.length; i++) {
      final candle = _parseCandle(rawCandles[i], '$path.candles[$i]', issues);
      if (candle != null) candles.add(candle);
    }
  }
  if (type == 'PREDICT_REPLAY' &&
      (candles.length < 2 || candles.first.close <= 0)) {
    issues.add(
      ContentIssue(
        path: '$path.candles',
        message: 'PREDICT_REPLAY needs a positive entry close and at least one future candle',
      ),
    );
  }
  final strip = _string(json['strip']);
  if ((type == 'TAP_CHART' || type == 'TAP_PATTERN') &&
      (correct == null ||
          correct < 0 ||
          (candles.isNotEmpty && correct >= candles.length))) {
    issues.add(
      ContentIssue(
        path: '$path.correctIndex',
        message: 'must point at a candle',
      ),
    );
  }
  if ((type == 'TAP_CHART' || type == 'TAP_PATTERN') &&
      candles.isEmpty &&
      strip == null) {
    issues.add(
      ContentIssue(
        path: '$path.candles',
        message: 'candles or a strip id is required',
      ),
    );
  }
  final parsedCandle = _parseCandle(json['candle'], '$path.candle', issues);
  final candle = parsedCandle ?? (candles.isEmpty ? null : candles.first);
  return LessonDrill(
    id: id,
    type: type,
    prompt: prompt,
    why: why,
    target: target,
    options: options,
    correctIndex: correct,
    visual: _string(json['visual']),
    strip: strip,
    candle: candle,
    answerLabel: _string(json['answerLabel']),
    candles: candles,
    tolerance: _int(json['tolerance']) ?? 0,
    categories: categories,
    sortItems: sortItems,
    passThreshold: passThreshold,
    mode: mode,
    buyPrice: buyPrice,
    sellPrice: _double(json['sellPrice']),
    quantity: quantity,
    chargeScheduleId: _string(json['chargeScheduleId']),
    ask: ask,
    tolerancePct: tolerancePct,
    holdingShares: holdingShares,
    holdingPrice: holdingPrice,
    holdingSymbol: holdingSymbol,
    eventKind: eventKind,
    eventFrom: eventFrom,
    eventTo: eventTo,
    dividendPerShare: dividendPerShare,
    expectedShares: expectedShares,
    expectedPrice: expectedPrice,
    expectedValue: expectedValue,
    priceTolerancePct: priceTolerancePct,
  );
}

String? _string(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

int? _int(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return null;
}

double? _double(Object? value) => value is num ? value.toDouble() : null;

/// Casts a decoded JSON object to the schema map type.
Map<String, Object?> contentMap(Object? raw) {
  if (raw is Map<String, Object?>) return raw;
  if (raw is Map) {
    return raw.map((key, value) => MapEntry(key.toString(), value as Object?));
  }
  return const <String, Object?>{};
}
