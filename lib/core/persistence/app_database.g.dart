// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ModuleProgressTable extends ModuleProgress
    with TableInfo<$ModuleProgressTable, ModuleProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModuleProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lessonsCompletedMeta = const VerificationMeta(
    'lessonsCompleted',
  );
  @override
  late final GeneratedColumn<int> lessonsCompleted = GeneratedColumn<int>(
    'lessons_completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bestMasteryScorePctMeta =
      const VerificationMeta('bestMasteryScorePct');
  @override
  late final GeneratedColumn<int> bestMasteryScorePct = GeneratedColumn<int>(
    'best_mastery_score_pct',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _masteryAttemptsMeta = const VerificationMeta(
    'masteryAttempts',
  );
  @override
  late final GeneratedColumn<int> masteryAttempts = GeneratedColumn<int>(
    'mastery_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    moduleId,
    status,
    lessonsCompleted,
    bestMasteryScorePct,
    masteryAttempts,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'module_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModuleProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('lessons_completed')) {
      context.handle(
        _lessonsCompletedMeta,
        lessonsCompleted.isAcceptableOrUnknown(
          data['lessons_completed']!,
          _lessonsCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lessonsCompletedMeta);
    }
    if (data.containsKey('best_mastery_score_pct')) {
      context.handle(
        _bestMasteryScorePctMeta,
        bestMasteryScorePct.isAcceptableOrUnknown(
          data['best_mastery_score_pct']!,
          _bestMasteryScorePctMeta,
        ),
      );
    }
    if (data.containsKey('mastery_attempts')) {
      context.handle(
        _masteryAttemptsMeta,
        masteryAttempts.isAcceptableOrUnknown(
          data['mastery_attempts']!,
          _masteryAttemptsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_masteryAttemptsMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {moduleId};
  @override
  ModuleProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModuleProgressData(
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      lessonsCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lessons_completed'],
      )!,
      bestMasteryScorePct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_mastery_score_pct'],
      ),
      masteryAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mastery_attempts'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $ModuleProgressTable createAlias(String alias) {
    return $ModuleProgressTable(attachedDatabase, alias);
  }
}

class ModuleProgressData extends DataClass
    implements Insertable<ModuleProgressData> {
  final String moduleId;
  final String status;
  final int lessonsCompleted;
  final int? bestMasteryScorePct;
  final int masteryAttempts;
  final DateTime? completedAt;
  const ModuleProgressData({
    required this.moduleId,
    required this.status,
    required this.lessonsCompleted,
    this.bestMasteryScorePct,
    required this.masteryAttempts,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['module_id'] = Variable<String>(moduleId);
    map['status'] = Variable<String>(status);
    map['lessons_completed'] = Variable<int>(lessonsCompleted);
    if (!nullToAbsent || bestMasteryScorePct != null) {
      map['best_mastery_score_pct'] = Variable<int>(bestMasteryScorePct);
    }
    map['mastery_attempts'] = Variable<int>(masteryAttempts);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  ModuleProgressCompanion toCompanion(bool nullToAbsent) {
    return ModuleProgressCompanion(
      moduleId: Value(moduleId),
      status: Value(status),
      lessonsCompleted: Value(lessonsCompleted),
      bestMasteryScorePct: bestMasteryScorePct == null && nullToAbsent
          ? const Value.absent()
          : Value(bestMasteryScorePct),
      masteryAttempts: Value(masteryAttempts),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory ModuleProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModuleProgressData(
      moduleId: serializer.fromJson<String>(json['moduleId']),
      status: serializer.fromJson<String>(json['status']),
      lessonsCompleted: serializer.fromJson<int>(json['lessonsCompleted']),
      bestMasteryScorePct: serializer.fromJson<int?>(
        json['bestMasteryScorePct'],
      ),
      masteryAttempts: serializer.fromJson<int>(json['masteryAttempts']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'moduleId': serializer.toJson<String>(moduleId),
      'status': serializer.toJson<String>(status),
      'lessonsCompleted': serializer.toJson<int>(lessonsCompleted),
      'bestMasteryScorePct': serializer.toJson<int?>(bestMasteryScorePct),
      'masteryAttempts': serializer.toJson<int>(masteryAttempts),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  ModuleProgressData copyWith({
    String? moduleId,
    String? status,
    int? lessonsCompleted,
    Value<int?> bestMasteryScorePct = const Value.absent(),
    int? masteryAttempts,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => ModuleProgressData(
    moduleId: moduleId ?? this.moduleId,
    status: status ?? this.status,
    lessonsCompleted: lessonsCompleted ?? this.lessonsCompleted,
    bestMasteryScorePct: bestMasteryScorePct.present
        ? bestMasteryScorePct.value
        : this.bestMasteryScorePct,
    masteryAttempts: masteryAttempts ?? this.masteryAttempts,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  ModuleProgressData copyWithCompanion(ModuleProgressCompanion data) {
    return ModuleProgressData(
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      status: data.status.present ? data.status.value : this.status,
      lessonsCompleted: data.lessonsCompleted.present
          ? data.lessonsCompleted.value
          : this.lessonsCompleted,
      bestMasteryScorePct: data.bestMasteryScorePct.present
          ? data.bestMasteryScorePct.value
          : this.bestMasteryScorePct,
      masteryAttempts: data.masteryAttempts.present
          ? data.masteryAttempts.value
          : this.masteryAttempts,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModuleProgressData(')
          ..write('moduleId: $moduleId, ')
          ..write('status: $status, ')
          ..write('lessonsCompleted: $lessonsCompleted, ')
          ..write('bestMasteryScorePct: $bestMasteryScorePct, ')
          ..write('masteryAttempts: $masteryAttempts, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    moduleId,
    status,
    lessonsCompleted,
    bestMasteryScorePct,
    masteryAttempts,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModuleProgressData &&
          other.moduleId == this.moduleId &&
          other.status == this.status &&
          other.lessonsCompleted == this.lessonsCompleted &&
          other.bestMasteryScorePct == this.bestMasteryScorePct &&
          other.masteryAttempts == this.masteryAttempts &&
          other.completedAt == this.completedAt);
}

class ModuleProgressCompanion extends UpdateCompanion<ModuleProgressData> {
  final Value<String> moduleId;
  final Value<String> status;
  final Value<int> lessonsCompleted;
  final Value<int?> bestMasteryScorePct;
  final Value<int> masteryAttempts;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const ModuleProgressCompanion({
    this.moduleId = const Value.absent(),
    this.status = const Value.absent(),
    this.lessonsCompleted = const Value.absent(),
    this.bestMasteryScorePct = const Value.absent(),
    this.masteryAttempts = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModuleProgressCompanion.insert({
    required String moduleId,
    required String status,
    required int lessonsCompleted,
    this.bestMasteryScorePct = const Value.absent(),
    required int masteryAttempts,
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : moduleId = Value(moduleId),
       status = Value(status),
       lessonsCompleted = Value(lessonsCompleted),
       masteryAttempts = Value(masteryAttempts);
  static Insertable<ModuleProgressData> custom({
    Expression<String>? moduleId,
    Expression<String>? status,
    Expression<int>? lessonsCompleted,
    Expression<int>? bestMasteryScorePct,
    Expression<int>? masteryAttempts,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (moduleId != null) 'module_id': moduleId,
      if (status != null) 'status': status,
      if (lessonsCompleted != null) 'lessons_completed': lessonsCompleted,
      if (bestMasteryScorePct != null)
        'best_mastery_score_pct': bestMasteryScorePct,
      if (masteryAttempts != null) 'mastery_attempts': masteryAttempts,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModuleProgressCompanion copyWith({
    Value<String>? moduleId,
    Value<String>? status,
    Value<int>? lessonsCompleted,
    Value<int?>? bestMasteryScorePct,
    Value<int>? masteryAttempts,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return ModuleProgressCompanion(
      moduleId: moduleId ?? this.moduleId,
      status: status ?? this.status,
      lessonsCompleted: lessonsCompleted ?? this.lessonsCompleted,
      bestMasteryScorePct: bestMasteryScorePct ?? this.bestMasteryScorePct,
      masteryAttempts: masteryAttempts ?? this.masteryAttempts,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lessonsCompleted.present) {
      map['lessons_completed'] = Variable<int>(lessonsCompleted.value);
    }
    if (bestMasteryScorePct.present) {
      map['best_mastery_score_pct'] = Variable<int>(bestMasteryScorePct.value);
    }
    if (masteryAttempts.present) {
      map['mastery_attempts'] = Variable<int>(masteryAttempts.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModuleProgressCompanion(')
          ..write('moduleId: $moduleId, ')
          ..write('status: $status, ')
          ..write('lessonsCompleted: $lessonsCompleted, ')
          ..write('bestMasteryScorePct: $bestMasteryScorePct, ')
          ..write('masteryAttempts: $masteryAttempts, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LessonProgressTable extends LessonProgress
    with TableInfo<$LessonProgressTable, LessonProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  @override
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _bestScorePctMeta = const VerificationMeta(
    'bestScorePct',
  );
  @override
  late final GeneratedColumn<int> bestScorePct = GeneratedColumn<int>(
    'best_score_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastStepIndexMeta = const VerificationMeta(
    'lastStepIndex',
  );
  @override
  late final GeneratedColumn<int> lastStepIndex = GeneratedColumn<int>(
    'last_step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastOpenedAtMeta = const VerificationMeta(
    'lastOpenedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastOpenedAt = GeneratedColumn<DateTime>(
    'last_opened_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    lessonId,
    moduleId,
    completed,
    bestScorePct,
    lastStepIndex,
    lastOpenedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    } else if (isInserting) {
      context.missing(_completedMeta);
    }
    if (data.containsKey('best_score_pct')) {
      context.handle(
        _bestScorePctMeta,
        bestScorePct.isAcceptableOrUnknown(
          data['best_score_pct']!,
          _bestScorePctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bestScorePctMeta);
    }
    if (data.containsKey('last_step_index')) {
      context.handle(
        _lastStepIndexMeta,
        lastStepIndex.isAcceptableOrUnknown(
          data['last_step_index']!,
          _lastStepIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastStepIndexMeta);
    }
    if (data.containsKey('last_opened_at')) {
      context.handle(
        _lastOpenedAtMeta,
        lastOpenedAt.isAcceptableOrUnknown(
          data['last_opened_at']!,
          _lastOpenedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lessonId};
  @override
  LessonProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonProgressData(
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson_id'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      bestScorePct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_score_pct'],
      )!,
      lastStepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_step_index'],
      )!,
      lastOpenedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_opened_at'],
      ),
    );
  }

  @override
  $LessonProgressTable createAlias(String alias) {
    return $LessonProgressTable(attachedDatabase, alias);
  }
}

class LessonProgressData extends DataClass
    implements Insertable<LessonProgressData> {
  final String lessonId;
  final String moduleId;
  final bool completed;
  final int bestScorePct;
  final int lastStepIndex;
  final DateTime? lastOpenedAt;
  const LessonProgressData({
    required this.lessonId,
    required this.moduleId,
    required this.completed,
    required this.bestScorePct,
    required this.lastStepIndex,
    this.lastOpenedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lesson_id'] = Variable<String>(lessonId);
    map['module_id'] = Variable<String>(moduleId);
    map['completed'] = Variable<bool>(completed);
    map['best_score_pct'] = Variable<int>(bestScorePct);
    map['last_step_index'] = Variable<int>(lastStepIndex);
    if (!nullToAbsent || lastOpenedAt != null) {
      map['last_opened_at'] = Variable<DateTime>(lastOpenedAt);
    }
    return map;
  }

  LessonProgressCompanion toCompanion(bool nullToAbsent) {
    return LessonProgressCompanion(
      lessonId: Value(lessonId),
      moduleId: Value(moduleId),
      completed: Value(completed),
      bestScorePct: Value(bestScorePct),
      lastStepIndex: Value(lastStepIndex),
      lastOpenedAt: lastOpenedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastOpenedAt),
    );
  }

  factory LessonProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonProgressData(
      lessonId: serializer.fromJson<String>(json['lessonId']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      completed: serializer.fromJson<bool>(json['completed']),
      bestScorePct: serializer.fromJson<int>(json['bestScorePct']),
      lastStepIndex: serializer.fromJson<int>(json['lastStepIndex']),
      lastOpenedAt: serializer.fromJson<DateTime?>(json['lastOpenedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lessonId': serializer.toJson<String>(lessonId),
      'moduleId': serializer.toJson<String>(moduleId),
      'completed': serializer.toJson<bool>(completed),
      'bestScorePct': serializer.toJson<int>(bestScorePct),
      'lastStepIndex': serializer.toJson<int>(lastStepIndex),
      'lastOpenedAt': serializer.toJson<DateTime?>(lastOpenedAt),
    };
  }

  LessonProgressData copyWith({
    String? lessonId,
    String? moduleId,
    bool? completed,
    int? bestScorePct,
    int? lastStepIndex,
    Value<DateTime?> lastOpenedAt = const Value.absent(),
  }) => LessonProgressData(
    lessonId: lessonId ?? this.lessonId,
    moduleId: moduleId ?? this.moduleId,
    completed: completed ?? this.completed,
    bestScorePct: bestScorePct ?? this.bestScorePct,
    lastStepIndex: lastStepIndex ?? this.lastStepIndex,
    lastOpenedAt: lastOpenedAt.present ? lastOpenedAt.value : this.lastOpenedAt,
  );
  LessonProgressData copyWithCompanion(LessonProgressCompanion data) {
    return LessonProgressData(
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      completed: data.completed.present ? data.completed.value : this.completed,
      bestScorePct: data.bestScorePct.present
          ? data.bestScorePct.value
          : this.bestScorePct,
      lastStepIndex: data.lastStepIndex.present
          ? data.lastStepIndex.value
          : this.lastStepIndex,
      lastOpenedAt: data.lastOpenedAt.present
          ? data.lastOpenedAt.value
          : this.lastOpenedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonProgressData(')
          ..write('lessonId: $lessonId, ')
          ..write('moduleId: $moduleId, ')
          ..write('completed: $completed, ')
          ..write('bestScorePct: $bestScorePct, ')
          ..write('lastStepIndex: $lastStepIndex, ')
          ..write('lastOpenedAt: $lastOpenedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    lessonId,
    moduleId,
    completed,
    bestScorePct,
    lastStepIndex,
    lastOpenedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonProgressData &&
          other.lessonId == this.lessonId &&
          other.moduleId == this.moduleId &&
          other.completed == this.completed &&
          other.bestScorePct == this.bestScorePct &&
          other.lastStepIndex == this.lastStepIndex &&
          other.lastOpenedAt == this.lastOpenedAt);
}

class LessonProgressCompanion extends UpdateCompanion<LessonProgressData> {
  final Value<String> lessonId;
  final Value<String> moduleId;
  final Value<bool> completed;
  final Value<int> bestScorePct;
  final Value<int> lastStepIndex;
  final Value<DateTime?> lastOpenedAt;
  final Value<int> rowid;
  const LessonProgressCompanion({
    this.lessonId = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.completed = const Value.absent(),
    this.bestScorePct = const Value.absent(),
    this.lastStepIndex = const Value.absent(),
    this.lastOpenedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonProgressCompanion.insert({
    required String lessonId,
    required String moduleId,
    required bool completed,
    required int bestScorePct,
    required int lastStepIndex,
    this.lastOpenedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : lessonId = Value(lessonId),
       moduleId = Value(moduleId),
       completed = Value(completed),
       bestScorePct = Value(bestScorePct),
       lastStepIndex = Value(lastStepIndex);
  static Insertable<LessonProgressData> custom({
    Expression<String>? lessonId,
    Expression<String>? moduleId,
    Expression<bool>? completed,
    Expression<int>? bestScorePct,
    Expression<int>? lastStepIndex,
    Expression<DateTime>? lastOpenedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lessonId != null) 'lesson_id': lessonId,
      if (moduleId != null) 'module_id': moduleId,
      if (completed != null) 'completed': completed,
      if (bestScorePct != null) 'best_score_pct': bestScorePct,
      if (lastStepIndex != null) 'last_step_index': lastStepIndex,
      if (lastOpenedAt != null) 'last_opened_at': lastOpenedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonProgressCompanion copyWith({
    Value<String>? lessonId,
    Value<String>? moduleId,
    Value<bool>? completed,
    Value<int>? bestScorePct,
    Value<int>? lastStepIndex,
    Value<DateTime?>? lastOpenedAt,
    Value<int>? rowid,
  }) {
    return LessonProgressCompanion(
      lessonId: lessonId ?? this.lessonId,
      moduleId: moduleId ?? this.moduleId,
      completed: completed ?? this.completed,
      bestScorePct: bestScorePct ?? this.bestScorePct,
      lastStepIndex: lastStepIndex ?? this.lastStepIndex,
      lastOpenedAt: lastOpenedAt ?? this.lastOpenedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (bestScorePct.present) {
      map['best_score_pct'] = Variable<int>(bestScorePct.value);
    }
    if (lastStepIndex.present) {
      map['last_step_index'] = Variable<int>(lastStepIndex.value);
    }
    if (lastOpenedAt.present) {
      map['last_opened_at'] = Variable<DateTime>(lastOpenedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonProgressCompanion(')
          ..write('lessonId: $lessonId, ')
          ..write('moduleId: $moduleId, ')
          ..write('completed: $completed, ')
          ..write('bestScorePct: $bestScorePct, ')
          ..write('lastStepIndex: $lastStepIndex, ')
          ..write('lastOpenedAt: $lastOpenedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DrillAttemptsTable extends DrillAttempts
    with TableInfo<$DrillAttemptsTable, DrillAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DrillAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _drillIdMeta = const VerificationMeta(
    'drillId',
  );
  @override
  late final GeneratedColumn<String> drillId = GeneratedColumn<String>(
    'drill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drillTypeMeta = const VerificationMeta(
    'drillType',
  );
  @override
  late final GeneratedColumn<String> drillType = GeneratedColumn<String>(
    'drill_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passedMeta = const VerificationMeta('passed');
  @override
  late final GeneratedColumn<bool> passed = GeneratedColumn<bool>(
    'passed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("passed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _scorePctMeta = const VerificationMeta(
    'scorePct',
  );
  @override
  late final GeneratedColumn<int> scorePct = GeneratedColumn<int>(
    'score_pct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptedAtMeta = const VerificationMeta(
    'attemptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> attemptedAt = GeneratedColumn<DateTime>(
    'attempted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    drillId,
    drillType,
    moduleId,
    source,
    passed,
    scorePct,
    durationMs,
    attemptedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drill_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<DrillAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('drill_id')) {
      context.handle(
        _drillIdMeta,
        drillId.isAcceptableOrUnknown(data['drill_id']!, _drillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_drillIdMeta);
    }
    if (data.containsKey('drill_type')) {
      context.handle(
        _drillTypeMeta,
        drillType.isAcceptableOrUnknown(data['drill_type']!, _drillTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_drillTypeMeta);
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('passed')) {
      context.handle(
        _passedMeta,
        passed.isAcceptableOrUnknown(data['passed']!, _passedMeta),
      );
    } else if (isInserting) {
      context.missing(_passedMeta);
    }
    if (data.containsKey('score_pct')) {
      context.handle(
        _scorePctMeta,
        scorePct.isAcceptableOrUnknown(data['score_pct']!, _scorePctMeta),
      );
    } else if (isInserting) {
      context.missing(_scorePctMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    if (data.containsKey('attempted_at')) {
      context.handle(
        _attemptedAtMeta,
        attemptedAt.isAcceptableOrUnknown(
          data['attempted_at']!,
          _attemptedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DrillAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DrillAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      drillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_id'],
      )!,
      drillType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_type'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      passed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}passed'],
      )!,
      scorePct: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_pct'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      attemptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}attempted_at'],
      )!,
    );
  }

  @override
  $DrillAttemptsTable createAlias(String alias) {
    return $DrillAttemptsTable(attachedDatabase, alias);
  }
}

class DrillAttempt extends DataClass implements Insertable<DrillAttempt> {
  final int id;
  final String drillId;
  final String drillType;
  final String moduleId;
  final String source;
  final bool passed;
  final int scorePct;
  final int durationMs;
  final DateTime attemptedAt;
  const DrillAttempt({
    required this.id,
    required this.drillId,
    required this.drillType,
    required this.moduleId,
    required this.source,
    required this.passed,
    required this.scorePct,
    required this.durationMs,
    required this.attemptedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['drill_id'] = Variable<String>(drillId);
    map['drill_type'] = Variable<String>(drillType);
    map['module_id'] = Variable<String>(moduleId);
    map['source'] = Variable<String>(source);
    map['passed'] = Variable<bool>(passed);
    map['score_pct'] = Variable<int>(scorePct);
    map['duration_ms'] = Variable<int>(durationMs);
    map['attempted_at'] = Variable<DateTime>(attemptedAt);
    return map;
  }

  DrillAttemptsCompanion toCompanion(bool nullToAbsent) {
    return DrillAttemptsCompanion(
      id: Value(id),
      drillId: Value(drillId),
      drillType: Value(drillType),
      moduleId: Value(moduleId),
      source: Value(source),
      passed: Value(passed),
      scorePct: Value(scorePct),
      durationMs: Value(durationMs),
      attemptedAt: Value(attemptedAt),
    );
  }

  factory DrillAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DrillAttempt(
      id: serializer.fromJson<int>(json['id']),
      drillId: serializer.fromJson<String>(json['drillId']),
      drillType: serializer.fromJson<String>(json['drillType']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      source: serializer.fromJson<String>(json['source']),
      passed: serializer.fromJson<bool>(json['passed']),
      scorePct: serializer.fromJson<int>(json['scorePct']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      attemptedAt: serializer.fromJson<DateTime>(json['attemptedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'drillId': serializer.toJson<String>(drillId),
      'drillType': serializer.toJson<String>(drillType),
      'moduleId': serializer.toJson<String>(moduleId),
      'source': serializer.toJson<String>(source),
      'passed': serializer.toJson<bool>(passed),
      'scorePct': serializer.toJson<int>(scorePct),
      'durationMs': serializer.toJson<int>(durationMs),
      'attemptedAt': serializer.toJson<DateTime>(attemptedAt),
    };
  }

  DrillAttempt copyWith({
    int? id,
    String? drillId,
    String? drillType,
    String? moduleId,
    String? source,
    bool? passed,
    int? scorePct,
    int? durationMs,
    DateTime? attemptedAt,
  }) => DrillAttempt(
    id: id ?? this.id,
    drillId: drillId ?? this.drillId,
    drillType: drillType ?? this.drillType,
    moduleId: moduleId ?? this.moduleId,
    source: source ?? this.source,
    passed: passed ?? this.passed,
    scorePct: scorePct ?? this.scorePct,
    durationMs: durationMs ?? this.durationMs,
    attemptedAt: attemptedAt ?? this.attemptedAt,
  );
  DrillAttempt copyWithCompanion(DrillAttemptsCompanion data) {
    return DrillAttempt(
      id: data.id.present ? data.id.value : this.id,
      drillId: data.drillId.present ? data.drillId.value : this.drillId,
      drillType: data.drillType.present ? data.drillType.value : this.drillType,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      source: data.source.present ? data.source.value : this.source,
      passed: data.passed.present ? data.passed.value : this.passed,
      scorePct: data.scorePct.present ? data.scorePct.value : this.scorePct,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      attemptedAt: data.attemptedAt.present
          ? data.attemptedAt.value
          : this.attemptedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DrillAttempt(')
          ..write('id: $id, ')
          ..write('drillId: $drillId, ')
          ..write('drillType: $drillType, ')
          ..write('moduleId: $moduleId, ')
          ..write('source: $source, ')
          ..write('passed: $passed, ')
          ..write('scorePct: $scorePct, ')
          ..write('durationMs: $durationMs, ')
          ..write('attemptedAt: $attemptedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    drillId,
    drillType,
    moduleId,
    source,
    passed,
    scorePct,
    durationMs,
    attemptedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DrillAttempt &&
          other.id == this.id &&
          other.drillId == this.drillId &&
          other.drillType == this.drillType &&
          other.moduleId == this.moduleId &&
          other.source == this.source &&
          other.passed == this.passed &&
          other.scorePct == this.scorePct &&
          other.durationMs == this.durationMs &&
          other.attemptedAt == this.attemptedAt);
}

class DrillAttemptsCompanion extends UpdateCompanion<DrillAttempt> {
  final Value<int> id;
  final Value<String> drillId;
  final Value<String> drillType;
  final Value<String> moduleId;
  final Value<String> source;
  final Value<bool> passed;
  final Value<int> scorePct;
  final Value<int> durationMs;
  final Value<DateTime> attemptedAt;
  const DrillAttemptsCompanion({
    this.id = const Value.absent(),
    this.drillId = const Value.absent(),
    this.drillType = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.source = const Value.absent(),
    this.passed = const Value.absent(),
    this.scorePct = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.attemptedAt = const Value.absent(),
  });
  DrillAttemptsCompanion.insert({
    this.id = const Value.absent(),
    required String drillId,
    required String drillType,
    required String moduleId,
    required String source,
    required bool passed,
    required int scorePct,
    required int durationMs,
    required DateTime attemptedAt,
  }) : drillId = Value(drillId),
       drillType = Value(drillType),
       moduleId = Value(moduleId),
       source = Value(source),
       passed = Value(passed),
       scorePct = Value(scorePct),
       durationMs = Value(durationMs),
       attemptedAt = Value(attemptedAt);
  static Insertable<DrillAttempt> custom({
    Expression<int>? id,
    Expression<String>? drillId,
    Expression<String>? drillType,
    Expression<String>? moduleId,
    Expression<String>? source,
    Expression<bool>? passed,
    Expression<int>? scorePct,
    Expression<int>? durationMs,
    Expression<DateTime>? attemptedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (drillId != null) 'drill_id': drillId,
      if (drillType != null) 'drill_type': drillType,
      if (moduleId != null) 'module_id': moduleId,
      if (source != null) 'source': source,
      if (passed != null) 'passed': passed,
      if (scorePct != null) 'score_pct': scorePct,
      if (durationMs != null) 'duration_ms': durationMs,
      if (attemptedAt != null) 'attempted_at': attemptedAt,
    });
  }

  DrillAttemptsCompanion copyWith({
    Value<int>? id,
    Value<String>? drillId,
    Value<String>? drillType,
    Value<String>? moduleId,
    Value<String>? source,
    Value<bool>? passed,
    Value<int>? scorePct,
    Value<int>? durationMs,
    Value<DateTime>? attemptedAt,
  }) {
    return DrillAttemptsCompanion(
      id: id ?? this.id,
      drillId: drillId ?? this.drillId,
      drillType: drillType ?? this.drillType,
      moduleId: moduleId ?? this.moduleId,
      source: source ?? this.source,
      passed: passed ?? this.passed,
      scorePct: scorePct ?? this.scorePct,
      durationMs: durationMs ?? this.durationMs,
      attemptedAt: attemptedAt ?? this.attemptedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (drillId.present) {
      map['drill_id'] = Variable<String>(drillId.value);
    }
    if (drillType.present) {
      map['drill_type'] = Variable<String>(drillType.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (passed.present) {
      map['passed'] = Variable<bool>(passed.value);
    }
    if (scorePct.present) {
      map['score_pct'] = Variable<int>(scorePct.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (attemptedAt.present) {
      map['attempted_at'] = Variable<DateTime>(attemptedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DrillAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('drillId: $drillId, ')
          ..write('drillType: $drillType, ')
          ..write('moduleId: $moduleId, ')
          ..write('source: $source, ')
          ..write('passed: $passed, ')
          ..write('scorePct: $scorePct, ')
          ..write('durationMs: $durationMs, ')
          ..write('attemptedAt: $attemptedAt')
          ..write(')'))
        .toString();
  }
}

class $SrsReviewQueueTable extends SrsReviewQueue
    with TableInfo<$SrsReviewQueueTable, SrsReviewQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsReviewQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _drillIdMeta = const VerificationMeta(
    'drillId',
  );
  @override
  late final GeneratedColumn<String> drillId = GeneratedColumn<String>(
    'drill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<int> step = GeneratedColumn<int>(
    'step',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    drillId,
    moduleId,
    step,
    repetitions,
    nextDueAt,
    addedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_review_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SrsReviewQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('drill_id')) {
      context.handle(
        _drillIdMeta,
        drillId.isAcceptableOrUnknown(data['drill_id']!, _drillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_drillIdMeta);
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    } else if (isInserting) {
      context.missing(_stepMeta);
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repetitionsMeta);
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {drillId};
  @override
  SrsReviewQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsReviewQueueData(
      drillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_id'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $SrsReviewQueueTable createAlias(String alias) {
    return $SrsReviewQueueTable(attachedDatabase, alias);
  }
}

class SrsReviewQueueData extends DataClass
    implements Insertable<SrsReviewQueueData> {
  final String drillId;
  final String moduleId;
  final int step;
  final int repetitions;
  final DateTime nextDueAt;
  final DateTime addedAt;
  const SrsReviewQueueData({
    required this.drillId,
    required this.moduleId,
    required this.step,
    required this.repetitions,
    required this.nextDueAt,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['drill_id'] = Variable<String>(drillId);
    map['module_id'] = Variable<String>(moduleId);
    map['step'] = Variable<int>(step);
    map['repetitions'] = Variable<int>(repetitions);
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  SrsReviewQueueCompanion toCompanion(bool nullToAbsent) {
    return SrsReviewQueueCompanion(
      drillId: Value(drillId),
      moduleId: Value(moduleId),
      step: Value(step),
      repetitions: Value(repetitions),
      nextDueAt: Value(nextDueAt),
      addedAt: Value(addedAt),
    );
  }

  factory SrsReviewQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsReviewQueueData(
      drillId: serializer.fromJson<String>(json['drillId']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      step: serializer.fromJson<int>(json['step']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'drillId': serializer.toJson<String>(drillId),
      'moduleId': serializer.toJson<String>(moduleId),
      'step': serializer.toJson<int>(step),
      'repetitions': serializer.toJson<int>(repetitions),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  SrsReviewQueueData copyWith({
    String? drillId,
    String? moduleId,
    int? step,
    int? repetitions,
    DateTime? nextDueAt,
    DateTime? addedAt,
  }) => SrsReviewQueueData(
    drillId: drillId ?? this.drillId,
    moduleId: moduleId ?? this.moduleId,
    step: step ?? this.step,
    repetitions: repetitions ?? this.repetitions,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    addedAt: addedAt ?? this.addedAt,
  );
  SrsReviewQueueData copyWithCompanion(SrsReviewQueueCompanion data) {
    return SrsReviewQueueData(
      drillId: data.drillId.present ? data.drillId.value : this.drillId,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      step: data.step.present ? data.step.value : this.step,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsReviewQueueData(')
          ..write('drillId: $drillId, ')
          ..write('moduleId: $moduleId, ')
          ..write('step: $step, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(drillId, moduleId, step, repetitions, nextDueAt, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsReviewQueueData &&
          other.drillId == this.drillId &&
          other.moduleId == this.moduleId &&
          other.step == this.step &&
          other.repetitions == this.repetitions &&
          other.nextDueAt == this.nextDueAt &&
          other.addedAt == this.addedAt);
}

class SrsReviewQueueCompanion extends UpdateCompanion<SrsReviewQueueData> {
  final Value<String> drillId;
  final Value<String> moduleId;
  final Value<int> step;
  final Value<int> repetitions;
  final Value<DateTime> nextDueAt;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const SrsReviewQueueCompanion({
    this.drillId = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.step = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SrsReviewQueueCompanion.insert({
    required String drillId,
    required String moduleId,
    required int step,
    required int repetitions,
    required DateTime nextDueAt,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : drillId = Value(drillId),
       moduleId = Value(moduleId),
       step = Value(step),
       repetitions = Value(repetitions),
       nextDueAt = Value(nextDueAt),
       addedAt = Value(addedAt);
  static Insertable<SrsReviewQueueData> custom({
    Expression<String>? drillId,
    Expression<String>? moduleId,
    Expression<int>? step,
    Expression<int>? repetitions,
    Expression<DateTime>? nextDueAt,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (drillId != null) 'drill_id': drillId,
      if (moduleId != null) 'module_id': moduleId,
      if (step != null) 'step': step,
      if (repetitions != null) 'repetitions': repetitions,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SrsReviewQueueCompanion copyWith({
    Value<String>? drillId,
    Value<String>? moduleId,
    Value<int>? step,
    Value<int>? repetitions,
    Value<DateTime>? nextDueAt,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return SrsReviewQueueCompanion(
      drillId: drillId ?? this.drillId,
      moduleId: moduleId ?? this.moduleId,
      step: step ?? this.step,
      repetitions: repetitions ?? this.repetitions,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (drillId.present) {
      map['drill_id'] = Variable<String>(drillId.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (step.present) {
      map['step'] = Variable<int>(step.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsReviewQueueCompanion(')
          ..write('drillId: $drillId, ')
          ..write('moduleId: $moduleId, ')
          ..write('step: $step, ')
          ..write('repetitions: $repetitions, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyStreakLogTable extends DailyStreakLog
    with TableInfo<$DailyStreakLogTable, DailyStreakLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyStreakLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localDateYmdMeta = const VerificationMeta(
    'localDateYmd',
  );
  @override
  late final GeneratedColumn<String> localDateYmd = GeneratedColumn<String>(
    'local_date_ymd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lessonCompletedMeta = const VerificationMeta(
    'lessonCompleted',
  );
  @override
  late final GeneratedColumn<bool> lessonCompleted = GeneratedColumn<bool>(
    'lesson_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("lesson_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _challengeCompletedMeta =
      const VerificationMeta('challengeCompleted');
  @override
  late final GeneratedColumn<bool> challengeCompleted = GeneratedColumn<bool>(
    'challenge_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("challenge_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _drillsCompletedMeta = const VerificationMeta(
    'drillsCompleted',
  );
  @override
  late final GeneratedColumn<int> drillsCompleted = GeneratedColumn<int>(
    'drills_completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _freezeUsedMeta = const VerificationMeta(
    'freezeUsed',
  );
  @override
  late final GeneratedColumn<bool> freezeUsed = GeneratedColumn<bool>(
    'freeze_used',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("freeze_used" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    localDateYmd,
    lessonCompleted,
    challengeCompleted,
    drillsCompleted,
    freezeUsed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_streak_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyStreakLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_date_ymd')) {
      context.handle(
        _localDateYmdMeta,
        localDateYmd.isAcceptableOrUnknown(
          data['local_date_ymd']!,
          _localDateYmdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateYmdMeta);
    }
    if (data.containsKey('lesson_completed')) {
      context.handle(
        _lessonCompletedMeta,
        lessonCompleted.isAcceptableOrUnknown(
          data['lesson_completed']!,
          _lessonCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lessonCompletedMeta);
    }
    if (data.containsKey('challenge_completed')) {
      context.handle(
        _challengeCompletedMeta,
        challengeCompleted.isAcceptableOrUnknown(
          data['challenge_completed']!,
          _challengeCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeCompletedMeta);
    }
    if (data.containsKey('drills_completed')) {
      context.handle(
        _drillsCompletedMeta,
        drillsCompleted.isAcceptableOrUnknown(
          data['drills_completed']!,
          _drillsCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_drillsCompletedMeta);
    }
    if (data.containsKey('freeze_used')) {
      context.handle(
        _freezeUsedMeta,
        freezeUsed.isAcceptableOrUnknown(data['freeze_used']!, _freezeUsedMeta),
      );
    } else if (isInserting) {
      context.missing(_freezeUsedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localDateYmd};
  @override
  DailyStreakLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyStreakLogData(
      localDateYmd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_ymd'],
      )!,
      lessonCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}lesson_completed'],
      )!,
      challengeCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}challenge_completed'],
      )!,
      drillsCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}drills_completed'],
      )!,
      freezeUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}freeze_used'],
      )!,
    );
  }

  @override
  $DailyStreakLogTable createAlias(String alias) {
    return $DailyStreakLogTable(attachedDatabase, alias);
  }
}

class DailyStreakLogData extends DataClass
    implements Insertable<DailyStreakLogData> {
  final String localDateYmd;
  final bool lessonCompleted;
  final bool challengeCompleted;
  final int drillsCompleted;
  final bool freezeUsed;
  const DailyStreakLogData({
    required this.localDateYmd,
    required this.lessonCompleted,
    required this.challengeCompleted,
    required this.drillsCompleted,
    required this.freezeUsed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_date_ymd'] = Variable<String>(localDateYmd);
    map['lesson_completed'] = Variable<bool>(lessonCompleted);
    map['challenge_completed'] = Variable<bool>(challengeCompleted);
    map['drills_completed'] = Variable<int>(drillsCompleted);
    map['freeze_used'] = Variable<bool>(freezeUsed);
    return map;
  }

  DailyStreakLogCompanion toCompanion(bool nullToAbsent) {
    return DailyStreakLogCompanion(
      localDateYmd: Value(localDateYmd),
      lessonCompleted: Value(lessonCompleted),
      challengeCompleted: Value(challengeCompleted),
      drillsCompleted: Value(drillsCompleted),
      freezeUsed: Value(freezeUsed),
    );
  }

  factory DailyStreakLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyStreakLogData(
      localDateYmd: serializer.fromJson<String>(json['localDateYmd']),
      lessonCompleted: serializer.fromJson<bool>(json['lessonCompleted']),
      challengeCompleted: serializer.fromJson<bool>(json['challengeCompleted']),
      drillsCompleted: serializer.fromJson<int>(json['drillsCompleted']),
      freezeUsed: serializer.fromJson<bool>(json['freezeUsed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localDateYmd': serializer.toJson<String>(localDateYmd),
      'lessonCompleted': serializer.toJson<bool>(lessonCompleted),
      'challengeCompleted': serializer.toJson<bool>(challengeCompleted),
      'drillsCompleted': serializer.toJson<int>(drillsCompleted),
      'freezeUsed': serializer.toJson<bool>(freezeUsed),
    };
  }

  DailyStreakLogData copyWith({
    String? localDateYmd,
    bool? lessonCompleted,
    bool? challengeCompleted,
    int? drillsCompleted,
    bool? freezeUsed,
  }) => DailyStreakLogData(
    localDateYmd: localDateYmd ?? this.localDateYmd,
    lessonCompleted: lessonCompleted ?? this.lessonCompleted,
    challengeCompleted: challengeCompleted ?? this.challengeCompleted,
    drillsCompleted: drillsCompleted ?? this.drillsCompleted,
    freezeUsed: freezeUsed ?? this.freezeUsed,
  );
  DailyStreakLogData copyWithCompanion(DailyStreakLogCompanion data) {
    return DailyStreakLogData(
      localDateYmd: data.localDateYmd.present
          ? data.localDateYmd.value
          : this.localDateYmd,
      lessonCompleted: data.lessonCompleted.present
          ? data.lessonCompleted.value
          : this.lessonCompleted,
      challengeCompleted: data.challengeCompleted.present
          ? data.challengeCompleted.value
          : this.challengeCompleted,
      drillsCompleted: data.drillsCompleted.present
          ? data.drillsCompleted.value
          : this.drillsCompleted,
      freezeUsed: data.freezeUsed.present
          ? data.freezeUsed.value
          : this.freezeUsed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyStreakLogData(')
          ..write('localDateYmd: $localDateYmd, ')
          ..write('lessonCompleted: $lessonCompleted, ')
          ..write('challengeCompleted: $challengeCompleted, ')
          ..write('drillsCompleted: $drillsCompleted, ')
          ..write('freezeUsed: $freezeUsed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    localDateYmd,
    lessonCompleted,
    challengeCompleted,
    drillsCompleted,
    freezeUsed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyStreakLogData &&
          other.localDateYmd == this.localDateYmd &&
          other.lessonCompleted == this.lessonCompleted &&
          other.challengeCompleted == this.challengeCompleted &&
          other.drillsCompleted == this.drillsCompleted &&
          other.freezeUsed == this.freezeUsed);
}

class DailyStreakLogCompanion extends UpdateCompanion<DailyStreakLogData> {
  final Value<String> localDateYmd;
  final Value<bool> lessonCompleted;
  final Value<bool> challengeCompleted;
  final Value<int> drillsCompleted;
  final Value<bool> freezeUsed;
  final Value<int> rowid;
  const DailyStreakLogCompanion({
    this.localDateYmd = const Value.absent(),
    this.lessonCompleted = const Value.absent(),
    this.challengeCompleted = const Value.absent(),
    this.drillsCompleted = const Value.absent(),
    this.freezeUsed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyStreakLogCompanion.insert({
    required String localDateYmd,
    required bool lessonCompleted,
    required bool challengeCompleted,
    required int drillsCompleted,
    required bool freezeUsed,
    this.rowid = const Value.absent(),
  }) : localDateYmd = Value(localDateYmd),
       lessonCompleted = Value(lessonCompleted),
       challengeCompleted = Value(challengeCompleted),
       drillsCompleted = Value(drillsCompleted),
       freezeUsed = Value(freezeUsed);
  static Insertable<DailyStreakLogData> custom({
    Expression<String>? localDateYmd,
    Expression<bool>? lessonCompleted,
    Expression<bool>? challengeCompleted,
    Expression<int>? drillsCompleted,
    Expression<bool>? freezeUsed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localDateYmd != null) 'local_date_ymd': localDateYmd,
      if (lessonCompleted != null) 'lesson_completed': lessonCompleted,
      if (challengeCompleted != null) 'challenge_completed': challengeCompleted,
      if (drillsCompleted != null) 'drills_completed': drillsCompleted,
      if (freezeUsed != null) 'freeze_used': freezeUsed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyStreakLogCompanion copyWith({
    Value<String>? localDateYmd,
    Value<bool>? lessonCompleted,
    Value<bool>? challengeCompleted,
    Value<int>? drillsCompleted,
    Value<bool>? freezeUsed,
    Value<int>? rowid,
  }) {
    return DailyStreakLogCompanion(
      localDateYmd: localDateYmd ?? this.localDateYmd,
      lessonCompleted: lessonCompleted ?? this.lessonCompleted,
      challengeCompleted: challengeCompleted ?? this.challengeCompleted,
      drillsCompleted: drillsCompleted ?? this.drillsCompleted,
      freezeUsed: freezeUsed ?? this.freezeUsed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localDateYmd.present) {
      map['local_date_ymd'] = Variable<String>(localDateYmd.value);
    }
    if (lessonCompleted.present) {
      map['lesson_completed'] = Variable<bool>(lessonCompleted.value);
    }
    if (challengeCompleted.present) {
      map['challenge_completed'] = Variable<bool>(challengeCompleted.value);
    }
    if (drillsCompleted.present) {
      map['drills_completed'] = Variable<int>(drillsCompleted.value);
    }
    if (freezeUsed.present) {
      map['freeze_used'] = Variable<bool>(freezeUsed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyStreakLogCompanion(')
          ..write('localDateYmd: $localDateYmd, ')
          ..write('lessonCompleted: $lessonCompleted, ')
          ..write('challengeCompleted: $challengeCompleted, ')
          ..write('drillsCompleted: $drillsCompleted, ')
          ..write('freezeUsed: $freezeUsed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StreakStateTable extends StreakState
    with TableInfo<$StreakStateTable, StreakStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentMeta = const VerificationMeta(
    'current',
  );
  @override
  late final GeneratedColumn<int> current = GeneratedColumn<int>(
    'current',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longestMeta = const VerificationMeta(
    'longest',
  );
  @override
  late final GeneratedColumn<int> longest = GeneratedColumn<int>(
    'longest',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _freezesStoredMeta = const VerificationMeta(
    'freezesStored',
  );
  @override
  late final GeneratedColumn<int> freezesStored = GeneratedColumn<int>(
    'freezes_stored',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastActiveYmdMeta = const VerificationMeta(
    'lastActiveYmd',
  );
  @override
  late final GeneratedColumn<String> lastActiveYmd = GeneratedColumn<String>(
    'last_active_ymd',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    current,
    longest,
    freezesStored,
    lastActiveYmd,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current')) {
      context.handle(
        _currentMeta,
        current.isAcceptableOrUnknown(data['current']!, _currentMeta),
      );
    } else if (isInserting) {
      context.missing(_currentMeta);
    }
    if (data.containsKey('longest')) {
      context.handle(
        _longestMeta,
        longest.isAcceptableOrUnknown(data['longest']!, _longestMeta),
      );
    } else if (isInserting) {
      context.missing(_longestMeta);
    }
    if (data.containsKey('freezes_stored')) {
      context.handle(
        _freezesStoredMeta,
        freezesStored.isAcceptableOrUnknown(
          data['freezes_stored']!,
          _freezesStoredMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_freezesStoredMeta);
    }
    if (data.containsKey('last_active_ymd')) {
      context.handle(
        _lastActiveYmdMeta,
        lastActiveYmd.isAcceptableOrUnknown(
          data['last_active_ymd']!,
          _lastActiveYmdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreakStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      current: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current'],
      )!,
      longest: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}longest'],
      )!,
      freezesStored: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freezes_stored'],
      )!,
      lastActiveYmd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_active_ymd'],
      ),
    );
  }

  @override
  $StreakStateTable createAlias(String alias) {
    return $StreakStateTable(attachedDatabase, alias);
  }
}

class StreakStateData extends DataClass implements Insertable<StreakStateData> {
  final int id;
  final int current;
  final int longest;
  final int freezesStored;
  final String? lastActiveYmd;
  const StreakStateData({
    required this.id,
    required this.current,
    required this.longest,
    required this.freezesStored,
    this.lastActiveYmd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['current'] = Variable<int>(current);
    map['longest'] = Variable<int>(longest);
    map['freezes_stored'] = Variable<int>(freezesStored);
    if (!nullToAbsent || lastActiveYmd != null) {
      map['last_active_ymd'] = Variable<String>(lastActiveYmd);
    }
    return map;
  }

  StreakStateCompanion toCompanion(bool nullToAbsent) {
    return StreakStateCompanion(
      id: Value(id),
      current: Value(current),
      longest: Value(longest),
      freezesStored: Value(freezesStored),
      lastActiveYmd: lastActiveYmd == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveYmd),
    );
  }

  factory StreakStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakStateData(
      id: serializer.fromJson<int>(json['id']),
      current: serializer.fromJson<int>(json['current']),
      longest: serializer.fromJson<int>(json['longest']),
      freezesStored: serializer.fromJson<int>(json['freezesStored']),
      lastActiveYmd: serializer.fromJson<String?>(json['lastActiveYmd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'current': serializer.toJson<int>(current),
      'longest': serializer.toJson<int>(longest),
      'freezesStored': serializer.toJson<int>(freezesStored),
      'lastActiveYmd': serializer.toJson<String?>(lastActiveYmd),
    };
  }

  StreakStateData copyWith({
    int? id,
    int? current,
    int? longest,
    int? freezesStored,
    Value<String?> lastActiveYmd = const Value.absent(),
  }) => StreakStateData(
    id: id ?? this.id,
    current: current ?? this.current,
    longest: longest ?? this.longest,
    freezesStored: freezesStored ?? this.freezesStored,
    lastActiveYmd: lastActiveYmd.present
        ? lastActiveYmd.value
        : this.lastActiveYmd,
  );
  StreakStateData copyWithCompanion(StreakStateCompanion data) {
    return StreakStateData(
      id: data.id.present ? data.id.value : this.id,
      current: data.current.present ? data.current.value : this.current,
      longest: data.longest.present ? data.longest.value : this.longest,
      freezesStored: data.freezesStored.present
          ? data.freezesStored.value
          : this.freezesStored,
      lastActiveYmd: data.lastActiveYmd.present
          ? data.lastActiveYmd.value
          : this.lastActiveYmd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateData(')
          ..write('id: $id, ')
          ..write('current: $current, ')
          ..write('longest: $longest, ')
          ..write('freezesStored: $freezesStored, ')
          ..write('lastActiveYmd: $lastActiveYmd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, current, longest, freezesStored, lastActiveYmd);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakStateData &&
          other.id == this.id &&
          other.current == this.current &&
          other.longest == this.longest &&
          other.freezesStored == this.freezesStored &&
          other.lastActiveYmd == this.lastActiveYmd);
}

class StreakStateCompanion extends UpdateCompanion<StreakStateData> {
  final Value<int> id;
  final Value<int> current;
  final Value<int> longest;
  final Value<int> freezesStored;
  final Value<String?> lastActiveYmd;
  const StreakStateCompanion({
    this.id = const Value.absent(),
    this.current = const Value.absent(),
    this.longest = const Value.absent(),
    this.freezesStored = const Value.absent(),
    this.lastActiveYmd = const Value.absent(),
  });
  StreakStateCompanion.insert({
    this.id = const Value.absent(),
    required int current,
    required int longest,
    required int freezesStored,
    this.lastActiveYmd = const Value.absent(),
  }) : current = Value(current),
       longest = Value(longest),
       freezesStored = Value(freezesStored);
  static Insertable<StreakStateData> custom({
    Expression<int>? id,
    Expression<int>? current,
    Expression<int>? longest,
    Expression<int>? freezesStored,
    Expression<String>? lastActiveYmd,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (current != null) 'current': current,
      if (longest != null) 'longest': longest,
      if (freezesStored != null) 'freezes_stored': freezesStored,
      if (lastActiveYmd != null) 'last_active_ymd': lastActiveYmd,
    });
  }

  StreakStateCompanion copyWith({
    Value<int>? id,
    Value<int>? current,
    Value<int>? longest,
    Value<int>? freezesStored,
    Value<String?>? lastActiveYmd,
  }) {
    return StreakStateCompanion(
      id: id ?? this.id,
      current: current ?? this.current,
      longest: longest ?? this.longest,
      freezesStored: freezesStored ?? this.freezesStored,
      lastActiveYmd: lastActiveYmd ?? this.lastActiveYmd,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (current.present) {
      map['current'] = Variable<int>(current.value);
    }
    if (longest.present) {
      map['longest'] = Variable<int>(longest.value);
    }
    if (freezesStored.present) {
      map['freezes_stored'] = Variable<int>(freezesStored.value);
    }
    if (lastActiveYmd.present) {
      map['last_active_ymd'] = Variable<String>(lastActiveYmd.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateCompanion(')
          ..write('id: $id, ')
          ..write('current: $current, ')
          ..write('longest: $longest, ')
          ..write('freezesStored: $freezesStored, ')
          ..write('lastActiveYmd: $lastActiveYmd')
          ..write(')'))
        .toString();
  }
}

class $DailyChallengeTable extends DailyChallenge
    with TableInfo<$DailyChallengeTable, DailyChallengeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyChallengeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localDateYmdMeta = const VerificationMeta(
    'localDateYmd',
  );
  @override
  late final GeneratedColumn<String> localDateYmd = GeneratedColumn<String>(
    'local_date_ymd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedMeta = const VerificationMeta('seed');
  @override
  late final GeneratedColumn<int> seed = GeneratedColumn<int>(
    'seed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drillIdsJsonMeta = const VerificationMeta(
    'drillIdsJson',
  );
  @override
  late final GeneratedColumn<String> drillIdsJson = GeneratedColumn<String>(
    'drill_ids_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultsJsonMeta = const VerificationMeta(
    'resultsJson',
  );
  @override
  late final GeneratedColumn<String> resultsJson = GeneratedColumn<String>(
    'results_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localDateYmd,
    seed,
    drillIdsJson,
    resultsJson,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_challenge';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyChallengeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_date_ymd')) {
      context.handle(
        _localDateYmdMeta,
        localDateYmd.isAcceptableOrUnknown(
          data['local_date_ymd']!,
          _localDateYmdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateYmdMeta);
    }
    if (data.containsKey('seed')) {
      context.handle(
        _seedMeta,
        seed.isAcceptableOrUnknown(data['seed']!, _seedMeta),
      );
    } else if (isInserting) {
      context.missing(_seedMeta);
    }
    if (data.containsKey('drill_ids_json')) {
      context.handle(
        _drillIdsJsonMeta,
        drillIdsJson.isAcceptableOrUnknown(
          data['drill_ids_json']!,
          _drillIdsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_drillIdsJsonMeta);
    }
    if (data.containsKey('results_json')) {
      context.handle(
        _resultsJsonMeta,
        resultsJson.isAcceptableOrUnknown(
          data['results_json']!,
          _resultsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultsJsonMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localDateYmd};
  @override
  DailyChallengeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyChallengeData(
      localDateYmd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_ymd'],
      )!,
      seed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed'],
      )!,
      drillIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_ids_json'],
      )!,
      resultsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}results_json'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $DailyChallengeTable createAlias(String alias) {
    return $DailyChallengeTable(attachedDatabase, alias);
  }
}

class DailyChallengeData extends DataClass
    implements Insertable<DailyChallengeData> {
  final String localDateYmd;
  final int seed;
  final String drillIdsJson;
  final String resultsJson;
  final DateTime? completedAt;
  const DailyChallengeData({
    required this.localDateYmd,
    required this.seed,
    required this.drillIdsJson,
    required this.resultsJson,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_date_ymd'] = Variable<String>(localDateYmd);
    map['seed'] = Variable<int>(seed);
    map['drill_ids_json'] = Variable<String>(drillIdsJson);
    map['results_json'] = Variable<String>(resultsJson);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  DailyChallengeCompanion toCompanion(bool nullToAbsent) {
    return DailyChallengeCompanion(
      localDateYmd: Value(localDateYmd),
      seed: Value(seed),
      drillIdsJson: Value(drillIdsJson),
      resultsJson: Value(resultsJson),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory DailyChallengeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyChallengeData(
      localDateYmd: serializer.fromJson<String>(json['localDateYmd']),
      seed: serializer.fromJson<int>(json['seed']),
      drillIdsJson: serializer.fromJson<String>(json['drillIdsJson']),
      resultsJson: serializer.fromJson<String>(json['resultsJson']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localDateYmd': serializer.toJson<String>(localDateYmd),
      'seed': serializer.toJson<int>(seed),
      'drillIdsJson': serializer.toJson<String>(drillIdsJson),
      'resultsJson': serializer.toJson<String>(resultsJson),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  DailyChallengeData copyWith({
    String? localDateYmd,
    int? seed,
    String? drillIdsJson,
    String? resultsJson,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => DailyChallengeData(
    localDateYmd: localDateYmd ?? this.localDateYmd,
    seed: seed ?? this.seed,
    drillIdsJson: drillIdsJson ?? this.drillIdsJson,
    resultsJson: resultsJson ?? this.resultsJson,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  DailyChallengeData copyWithCompanion(DailyChallengeCompanion data) {
    return DailyChallengeData(
      localDateYmd: data.localDateYmd.present
          ? data.localDateYmd.value
          : this.localDateYmd,
      seed: data.seed.present ? data.seed.value : this.seed,
      drillIdsJson: data.drillIdsJson.present
          ? data.drillIdsJson.value
          : this.drillIdsJson,
      resultsJson: data.resultsJson.present
          ? data.resultsJson.value
          : this.resultsJson,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyChallengeData(')
          ..write('localDateYmd: $localDateYmd, ')
          ..write('seed: $seed, ')
          ..write('drillIdsJson: $drillIdsJson, ')
          ..write('resultsJson: $resultsJson, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(localDateYmd, seed, drillIdsJson, resultsJson, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyChallengeData &&
          other.localDateYmd == this.localDateYmd &&
          other.seed == this.seed &&
          other.drillIdsJson == this.drillIdsJson &&
          other.resultsJson == this.resultsJson &&
          other.completedAt == this.completedAt);
}

class DailyChallengeCompanion extends UpdateCompanion<DailyChallengeData> {
  final Value<String> localDateYmd;
  final Value<int> seed;
  final Value<String> drillIdsJson;
  final Value<String> resultsJson;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const DailyChallengeCompanion({
    this.localDateYmd = const Value.absent(),
    this.seed = const Value.absent(),
    this.drillIdsJson = const Value.absent(),
    this.resultsJson = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyChallengeCompanion.insert({
    required String localDateYmd,
    required int seed,
    required String drillIdsJson,
    required String resultsJson,
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : localDateYmd = Value(localDateYmd),
       seed = Value(seed),
       drillIdsJson = Value(drillIdsJson),
       resultsJson = Value(resultsJson);
  static Insertable<DailyChallengeData> custom({
    Expression<String>? localDateYmd,
    Expression<int>? seed,
    Expression<String>? drillIdsJson,
    Expression<String>? resultsJson,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localDateYmd != null) 'local_date_ymd': localDateYmd,
      if (seed != null) 'seed': seed,
      if (drillIdsJson != null) 'drill_ids_json': drillIdsJson,
      if (resultsJson != null) 'results_json': resultsJson,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyChallengeCompanion copyWith({
    Value<String>? localDateYmd,
    Value<int>? seed,
    Value<String>? drillIdsJson,
    Value<String>? resultsJson,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return DailyChallengeCompanion(
      localDateYmd: localDateYmd ?? this.localDateYmd,
      seed: seed ?? this.seed,
      drillIdsJson: drillIdsJson ?? this.drillIdsJson,
      resultsJson: resultsJson ?? this.resultsJson,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localDateYmd.present) {
      map['local_date_ymd'] = Variable<String>(localDateYmd.value);
    }
    if (seed.present) {
      map['seed'] = Variable<int>(seed.value);
    }
    if (drillIdsJson.present) {
      map['drill_ids_json'] = Variable<String>(drillIdsJson.value);
    }
    if (resultsJson.present) {
      map['results_json'] = Variable<String>(resultsJson.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyChallengeCompanion(')
          ..write('localDateYmd: $localDateYmd, ')
          ..write('seed: $seed, ')
          ..write('drillIdsJson: $drillIdsJson, ')
          ..write('resultsJson: $resultsJson, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReplaySessionsTable extends ReplaySessions
    with TableInfo<$ReplaySessionsTable, ReplaySession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReplaySessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _seedMeta = const VerificationMeta('seed');
  @override
  late final GeneratedColumn<int> seed = GeneratedColumn<int>(
    'seed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startingCapitalMeta = const VerificationMeta(
    'startingCapital',
  );
  @override
  late final GeneratedColumn<int> startingCapital = GeneratedColumn<int>(
    'starting_capital',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endingCapitalMeta = const VerificationMeta(
    'endingCapital',
  );
  @override
  late final GeneratedColumn<int> endingCapital = GeneratedColumn<int>(
    'ending_capital',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxDrawdownPctMeta = const VerificationMeta(
    'maxDrawdownPct',
  );
  @override
  late final GeneratedColumn<double> maxDrawdownPct = GeneratedColumn<double>(
    'max_drawdown_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riskRuleViolationsMeta =
      const VerificationMeta('riskRuleViolations');
  @override
  late final GeneratedColumn<int> riskRuleViolations = GeneratedColumn<int>(
    'risk_rule_violations',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tradesJsonMeta = const VerificationMeta(
    'tradesJson',
  );
  @override
  late final GeneratedColumn<String> tradesJson = GeneratedColumn<String>(
    'trades_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playedAtMeta = const VerificationMeta(
    'playedAt',
  );
  @override
  late final GeneratedColumn<DateTime> playedAt = GeneratedColumn<DateTime>(
    'played_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    seed,
    startingCapital,
    endingCapital,
    maxDrawdownPct,
    riskRuleViolations,
    tradesJson,
    playedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'replay_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReplaySession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('seed')) {
      context.handle(
        _seedMeta,
        seed.isAcceptableOrUnknown(data['seed']!, _seedMeta),
      );
    } else if (isInserting) {
      context.missing(_seedMeta);
    }
    if (data.containsKey('starting_capital')) {
      context.handle(
        _startingCapitalMeta,
        startingCapital.isAcceptableOrUnknown(
          data['starting_capital']!,
          _startingCapitalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startingCapitalMeta);
    }
    if (data.containsKey('ending_capital')) {
      context.handle(
        _endingCapitalMeta,
        endingCapital.isAcceptableOrUnknown(
          data['ending_capital']!,
          _endingCapitalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endingCapitalMeta);
    }
    if (data.containsKey('max_drawdown_pct')) {
      context.handle(
        _maxDrawdownPctMeta,
        maxDrawdownPct.isAcceptableOrUnknown(
          data['max_drawdown_pct']!,
          _maxDrawdownPctMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxDrawdownPctMeta);
    }
    if (data.containsKey('risk_rule_violations')) {
      context.handle(
        _riskRuleViolationsMeta,
        riskRuleViolations.isAcceptableOrUnknown(
          data['risk_rule_violations']!,
          _riskRuleViolationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_riskRuleViolationsMeta);
    }
    if (data.containsKey('trades_json')) {
      context.handle(
        _tradesJsonMeta,
        tradesJson.isAcceptableOrUnknown(data['trades_json']!, _tradesJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_tradesJsonMeta);
    }
    if (data.containsKey('played_at')) {
      context.handle(
        _playedAtMeta,
        playedAt.isAcceptableOrUnknown(data['played_at']!, _playedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_playedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReplaySession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReplaySession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      seed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed'],
      )!,
      startingCapital: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}starting_capital'],
      )!,
      endingCapital: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ending_capital'],
      )!,
      maxDrawdownPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_drawdown_pct'],
      )!,
      riskRuleViolations: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}risk_rule_violations'],
      )!,
      tradesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trades_json'],
      )!,
      playedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}played_at'],
      )!,
    );
  }

  @override
  $ReplaySessionsTable createAlias(String alias) {
    return $ReplaySessionsTable(attachedDatabase, alias);
  }
}

class ReplaySession extends DataClass implements Insertable<ReplaySession> {
  final int id;
  final int seed;
  final int startingCapital;
  final int endingCapital;
  final double maxDrawdownPct;
  final int riskRuleViolations;
  final String tradesJson;
  final DateTime playedAt;
  const ReplaySession({
    required this.id,
    required this.seed,
    required this.startingCapital,
    required this.endingCapital,
    required this.maxDrawdownPct,
    required this.riskRuleViolations,
    required this.tradesJson,
    required this.playedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['seed'] = Variable<int>(seed);
    map['starting_capital'] = Variable<int>(startingCapital);
    map['ending_capital'] = Variable<int>(endingCapital);
    map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct);
    map['risk_rule_violations'] = Variable<int>(riskRuleViolations);
    map['trades_json'] = Variable<String>(tradesJson);
    map['played_at'] = Variable<DateTime>(playedAt);
    return map;
  }

  ReplaySessionsCompanion toCompanion(bool nullToAbsent) {
    return ReplaySessionsCompanion(
      id: Value(id),
      seed: Value(seed),
      startingCapital: Value(startingCapital),
      endingCapital: Value(endingCapital),
      maxDrawdownPct: Value(maxDrawdownPct),
      riskRuleViolations: Value(riskRuleViolations),
      tradesJson: Value(tradesJson),
      playedAt: Value(playedAt),
    );
  }

  factory ReplaySession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReplaySession(
      id: serializer.fromJson<int>(json['id']),
      seed: serializer.fromJson<int>(json['seed']),
      startingCapital: serializer.fromJson<int>(json['startingCapital']),
      endingCapital: serializer.fromJson<int>(json['endingCapital']),
      maxDrawdownPct: serializer.fromJson<double>(json['maxDrawdownPct']),
      riskRuleViolations: serializer.fromJson<int>(json['riskRuleViolations']),
      tradesJson: serializer.fromJson<String>(json['tradesJson']),
      playedAt: serializer.fromJson<DateTime>(json['playedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'seed': serializer.toJson<int>(seed),
      'startingCapital': serializer.toJson<int>(startingCapital),
      'endingCapital': serializer.toJson<int>(endingCapital),
      'maxDrawdownPct': serializer.toJson<double>(maxDrawdownPct),
      'riskRuleViolations': serializer.toJson<int>(riskRuleViolations),
      'tradesJson': serializer.toJson<String>(tradesJson),
      'playedAt': serializer.toJson<DateTime>(playedAt),
    };
  }

  ReplaySession copyWith({
    int? id,
    int? seed,
    int? startingCapital,
    int? endingCapital,
    double? maxDrawdownPct,
    int? riskRuleViolations,
    String? tradesJson,
    DateTime? playedAt,
  }) => ReplaySession(
    id: id ?? this.id,
    seed: seed ?? this.seed,
    startingCapital: startingCapital ?? this.startingCapital,
    endingCapital: endingCapital ?? this.endingCapital,
    maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
    riskRuleViolations: riskRuleViolations ?? this.riskRuleViolations,
    tradesJson: tradesJson ?? this.tradesJson,
    playedAt: playedAt ?? this.playedAt,
  );
  ReplaySession copyWithCompanion(ReplaySessionsCompanion data) {
    return ReplaySession(
      id: data.id.present ? data.id.value : this.id,
      seed: data.seed.present ? data.seed.value : this.seed,
      startingCapital: data.startingCapital.present
          ? data.startingCapital.value
          : this.startingCapital,
      endingCapital: data.endingCapital.present
          ? data.endingCapital.value
          : this.endingCapital,
      maxDrawdownPct: data.maxDrawdownPct.present
          ? data.maxDrawdownPct.value
          : this.maxDrawdownPct,
      riskRuleViolations: data.riskRuleViolations.present
          ? data.riskRuleViolations.value
          : this.riskRuleViolations,
      tradesJson: data.tradesJson.present
          ? data.tradesJson.value
          : this.tradesJson,
      playedAt: data.playedAt.present ? data.playedAt.value : this.playedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReplaySession(')
          ..write('id: $id, ')
          ..write('seed: $seed, ')
          ..write('startingCapital: $startingCapital, ')
          ..write('endingCapital: $endingCapital, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('riskRuleViolations: $riskRuleViolations, ')
          ..write('tradesJson: $tradesJson, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    seed,
    startingCapital,
    endingCapital,
    maxDrawdownPct,
    riskRuleViolations,
    tradesJson,
    playedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplaySession &&
          other.id == this.id &&
          other.seed == this.seed &&
          other.startingCapital == this.startingCapital &&
          other.endingCapital == this.endingCapital &&
          other.maxDrawdownPct == this.maxDrawdownPct &&
          other.riskRuleViolations == this.riskRuleViolations &&
          other.tradesJson == this.tradesJson &&
          other.playedAt == this.playedAt);
}

class ReplaySessionsCompanion extends UpdateCompanion<ReplaySession> {
  final Value<int> id;
  final Value<int> seed;
  final Value<int> startingCapital;
  final Value<int> endingCapital;
  final Value<double> maxDrawdownPct;
  final Value<int> riskRuleViolations;
  final Value<String> tradesJson;
  final Value<DateTime> playedAt;
  const ReplaySessionsCompanion({
    this.id = const Value.absent(),
    this.seed = const Value.absent(),
    this.startingCapital = const Value.absent(),
    this.endingCapital = const Value.absent(),
    this.maxDrawdownPct = const Value.absent(),
    this.riskRuleViolations = const Value.absent(),
    this.tradesJson = const Value.absent(),
    this.playedAt = const Value.absent(),
  });
  ReplaySessionsCompanion.insert({
    this.id = const Value.absent(),
    required int seed,
    required int startingCapital,
    required int endingCapital,
    required double maxDrawdownPct,
    required int riskRuleViolations,
    required String tradesJson,
    required DateTime playedAt,
  }) : seed = Value(seed),
       startingCapital = Value(startingCapital),
       endingCapital = Value(endingCapital),
       maxDrawdownPct = Value(maxDrawdownPct),
       riskRuleViolations = Value(riskRuleViolations),
       tradesJson = Value(tradesJson),
       playedAt = Value(playedAt);
  static Insertable<ReplaySession> custom({
    Expression<int>? id,
    Expression<int>? seed,
    Expression<int>? startingCapital,
    Expression<int>? endingCapital,
    Expression<double>? maxDrawdownPct,
    Expression<int>? riskRuleViolations,
    Expression<String>? tradesJson,
    Expression<DateTime>? playedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (seed != null) 'seed': seed,
      if (startingCapital != null) 'starting_capital': startingCapital,
      if (endingCapital != null) 'ending_capital': endingCapital,
      if (maxDrawdownPct != null) 'max_drawdown_pct': maxDrawdownPct,
      if (riskRuleViolations != null)
        'risk_rule_violations': riskRuleViolations,
      if (tradesJson != null) 'trades_json': tradesJson,
      if (playedAt != null) 'played_at': playedAt,
    });
  }

  ReplaySessionsCompanion copyWith({
    Value<int>? id,
    Value<int>? seed,
    Value<int>? startingCapital,
    Value<int>? endingCapital,
    Value<double>? maxDrawdownPct,
    Value<int>? riskRuleViolations,
    Value<String>? tradesJson,
    Value<DateTime>? playedAt,
  }) {
    return ReplaySessionsCompanion(
      id: id ?? this.id,
      seed: seed ?? this.seed,
      startingCapital: startingCapital ?? this.startingCapital,
      endingCapital: endingCapital ?? this.endingCapital,
      maxDrawdownPct: maxDrawdownPct ?? this.maxDrawdownPct,
      riskRuleViolations: riskRuleViolations ?? this.riskRuleViolations,
      tradesJson: tradesJson ?? this.tradesJson,
      playedAt: playedAt ?? this.playedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (seed.present) {
      map['seed'] = Variable<int>(seed.value);
    }
    if (startingCapital.present) {
      map['starting_capital'] = Variable<int>(startingCapital.value);
    }
    if (endingCapital.present) {
      map['ending_capital'] = Variable<int>(endingCapital.value);
    }
    if (maxDrawdownPct.present) {
      map['max_drawdown_pct'] = Variable<double>(maxDrawdownPct.value);
    }
    if (riskRuleViolations.present) {
      map['risk_rule_violations'] = Variable<int>(riskRuleViolations.value);
    }
    if (tradesJson.present) {
      map['trades_json'] = Variable<String>(tradesJson.value);
    }
    if (playedAt.present) {
      map['played_at'] = Variable<DateTime>(playedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReplaySessionsCompanion(')
          ..write('id: $id, ')
          ..write('seed: $seed, ')
          ..write('startingCapital: $startingCapital, ')
          ..write('endingCapital: $endingCapital, ')
          ..write('maxDrawdownPct: $maxDrawdownPct, ')
          ..write('riskRuleViolations: $riskRuleViolations, ')
          ..write('tradesJson: $tradesJson, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }
}

class $ReplayInProgressTable extends ReplayInProgress
    with TableInfo<$ReplayInProgressTable, ReplayInProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReplayInProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seedMeta = const VerificationMeta('seed');
  @override
  late final GeneratedColumn<int> seed = GeneratedColumn<int>(
    'seed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _candleIndexMeta = const VerificationMeta(
    'candleIndex',
  );
  @override
  late final GeneratedColumn<int> candleIndex = GeneratedColumn<int>(
    'candle_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cashMeta = const VerificationMeta('cash');
  @override
  late final GeneratedColumn<int> cash = GeneratedColumn<int>(
    'cash',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionJsonMeta = const VerificationMeta(
    'positionJson',
  );
  @override
  late final GeneratedColumn<String> positionJson = GeneratedColumn<String>(
    'position_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordersJsonMeta = const VerificationMeta(
    'ordersJson',
  );
  @override
  late final GeneratedColumn<String> ordersJson = GeneratedColumn<String>(
    'orders_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    seed,
    candleIndex,
    cash,
    positionJson,
    ordersJson,
    savedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'replay_in_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReplayInProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('seed')) {
      context.handle(
        _seedMeta,
        seed.isAcceptableOrUnknown(data['seed']!, _seedMeta),
      );
    } else if (isInserting) {
      context.missing(_seedMeta);
    }
    if (data.containsKey('candle_index')) {
      context.handle(
        _candleIndexMeta,
        candleIndex.isAcceptableOrUnknown(
          data['candle_index']!,
          _candleIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_candleIndexMeta);
    }
    if (data.containsKey('cash')) {
      context.handle(
        _cashMeta,
        cash.isAcceptableOrUnknown(data['cash']!, _cashMeta),
      );
    } else if (isInserting) {
      context.missing(_cashMeta);
    }
    if (data.containsKey('position_json')) {
      context.handle(
        _positionJsonMeta,
        positionJson.isAcceptableOrUnknown(
          data['position_json']!,
          _positionJsonMeta,
        ),
      );
    }
    if (data.containsKey('orders_json')) {
      context.handle(
        _ordersJsonMeta,
        ordersJson.isAcceptableOrUnknown(data['orders_json']!, _ordersJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_ordersJsonMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReplayInProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReplayInProgressData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      seed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seed'],
      )!,
      candleIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}candle_index'],
      )!,
      cash: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cash'],
      )!,
      positionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}position_json'],
      ),
      ordersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}orders_json'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $ReplayInProgressTable createAlias(String alias) {
    return $ReplayInProgressTable(attachedDatabase, alias);
  }
}

class ReplayInProgressData extends DataClass
    implements Insertable<ReplayInProgressData> {
  final int id;
  final int seed;
  final int candleIndex;
  final int cash;
  final String? positionJson;
  final String ordersJson;
  final DateTime savedAt;
  const ReplayInProgressData({
    required this.id,
    required this.seed,
    required this.candleIndex,
    required this.cash,
    this.positionJson,
    required this.ordersJson,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['seed'] = Variable<int>(seed);
    map['candle_index'] = Variable<int>(candleIndex);
    map['cash'] = Variable<int>(cash);
    if (!nullToAbsent || positionJson != null) {
      map['position_json'] = Variable<String>(positionJson);
    }
    map['orders_json'] = Variable<String>(ordersJson);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  ReplayInProgressCompanion toCompanion(bool nullToAbsent) {
    return ReplayInProgressCompanion(
      id: Value(id),
      seed: Value(seed),
      candleIndex: Value(candleIndex),
      cash: Value(cash),
      positionJson: positionJson == null && nullToAbsent
          ? const Value.absent()
          : Value(positionJson),
      ordersJson: Value(ordersJson),
      savedAt: Value(savedAt),
    );
  }

  factory ReplayInProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReplayInProgressData(
      id: serializer.fromJson<int>(json['id']),
      seed: serializer.fromJson<int>(json['seed']),
      candleIndex: serializer.fromJson<int>(json['candleIndex']),
      cash: serializer.fromJson<int>(json['cash']),
      positionJson: serializer.fromJson<String?>(json['positionJson']),
      ordersJson: serializer.fromJson<String>(json['ordersJson']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'seed': serializer.toJson<int>(seed),
      'candleIndex': serializer.toJson<int>(candleIndex),
      'cash': serializer.toJson<int>(cash),
      'positionJson': serializer.toJson<String?>(positionJson),
      'ordersJson': serializer.toJson<String>(ordersJson),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  ReplayInProgressData copyWith({
    int? id,
    int? seed,
    int? candleIndex,
    int? cash,
    Value<String?> positionJson = const Value.absent(),
    String? ordersJson,
    DateTime? savedAt,
  }) => ReplayInProgressData(
    id: id ?? this.id,
    seed: seed ?? this.seed,
    candleIndex: candleIndex ?? this.candleIndex,
    cash: cash ?? this.cash,
    positionJson: positionJson.present ? positionJson.value : this.positionJson,
    ordersJson: ordersJson ?? this.ordersJson,
    savedAt: savedAt ?? this.savedAt,
  );
  ReplayInProgressData copyWithCompanion(ReplayInProgressCompanion data) {
    return ReplayInProgressData(
      id: data.id.present ? data.id.value : this.id,
      seed: data.seed.present ? data.seed.value : this.seed,
      candleIndex: data.candleIndex.present
          ? data.candleIndex.value
          : this.candleIndex,
      cash: data.cash.present ? data.cash.value : this.cash,
      positionJson: data.positionJson.present
          ? data.positionJson.value
          : this.positionJson,
      ordersJson: data.ordersJson.present
          ? data.ordersJson.value
          : this.ordersJson,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReplayInProgressData(')
          ..write('id: $id, ')
          ..write('seed: $seed, ')
          ..write('candleIndex: $candleIndex, ')
          ..write('cash: $cash, ')
          ..write('positionJson: $positionJson, ')
          ..write('ordersJson: $ordersJson, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    seed,
    candleIndex,
    cash,
    positionJson,
    ordersJson,
    savedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplayInProgressData &&
          other.id == this.id &&
          other.seed == this.seed &&
          other.candleIndex == this.candleIndex &&
          other.cash == this.cash &&
          other.positionJson == this.positionJson &&
          other.ordersJson == this.ordersJson &&
          other.savedAt == this.savedAt);
}

class ReplayInProgressCompanion extends UpdateCompanion<ReplayInProgressData> {
  final Value<int> id;
  final Value<int> seed;
  final Value<int> candleIndex;
  final Value<int> cash;
  final Value<String?> positionJson;
  final Value<String> ordersJson;
  final Value<DateTime> savedAt;
  const ReplayInProgressCompanion({
    this.id = const Value.absent(),
    this.seed = const Value.absent(),
    this.candleIndex = const Value.absent(),
    this.cash = const Value.absent(),
    this.positionJson = const Value.absent(),
    this.ordersJson = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  ReplayInProgressCompanion.insert({
    this.id = const Value.absent(),
    required int seed,
    required int candleIndex,
    required int cash,
    this.positionJson = const Value.absent(),
    required String ordersJson,
    required DateTime savedAt,
  }) : seed = Value(seed),
       candleIndex = Value(candleIndex),
       cash = Value(cash),
       ordersJson = Value(ordersJson),
       savedAt = Value(savedAt);
  static Insertable<ReplayInProgressData> custom({
    Expression<int>? id,
    Expression<int>? seed,
    Expression<int>? candleIndex,
    Expression<int>? cash,
    Expression<String>? positionJson,
    Expression<String>? ordersJson,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (seed != null) 'seed': seed,
      if (candleIndex != null) 'candle_index': candleIndex,
      if (cash != null) 'cash': cash,
      if (positionJson != null) 'position_json': positionJson,
      if (ordersJson != null) 'orders_json': ordersJson,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  ReplayInProgressCompanion copyWith({
    Value<int>? id,
    Value<int>? seed,
    Value<int>? candleIndex,
    Value<int>? cash,
    Value<String?>? positionJson,
    Value<String>? ordersJson,
    Value<DateTime>? savedAt,
  }) {
    return ReplayInProgressCompanion(
      id: id ?? this.id,
      seed: seed ?? this.seed,
      candleIndex: candleIndex ?? this.candleIndex,
      cash: cash ?? this.cash,
      positionJson: positionJson ?? this.positionJson,
      ordersJson: ordersJson ?? this.ordersJson,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (seed.present) {
      map['seed'] = Variable<int>(seed.value);
    }
    if (candleIndex.present) {
      map['candle_index'] = Variable<int>(candleIndex.value);
    }
    if (cash.present) {
      map['cash'] = Variable<int>(cash.value);
    }
    if (positionJson.present) {
      map['position_json'] = Variable<String>(positionJson.value);
    }
    if (ordersJson.present) {
      map['orders_json'] = Variable<String>(ordersJson.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReplayInProgressCompanion(')
          ..write('id: $id, ')
          ..write('seed: $seed, ')
          ..write('candleIndex: $candleIndex, ')
          ..write('cash: $cash, ')
          ..write('positionJson: $positionJson, ')
          ..write('ordersJson: $ordersJson, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

class $ActiveSessionTable extends ActiveSession
    with TableInfo<$ActiveSessionTable, ActiveSessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveSessionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drillIdMeta = const VerificationMeta(
    'drillId',
  );
  @override
  late final GeneratedColumn<String> drillId = GeneratedColumn<String>(
    'drill_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepIndexMeta = const VerificationMeta(
    'stepIndex',
  );
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
    'step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answersJsonMeta = const VerificationMeta(
    'answersJson',
  );
  @override
  late final GeneratedColumn<String> answersJson = GeneratedColumn<String>(
    'answers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    route,
    drillId,
    stepIndex,
    answersJson,
    startedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_session';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveSessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    } else if (isInserting) {
      context.missing(_routeMeta);
    }
    if (data.containsKey('drill_id')) {
      context.handle(
        _drillIdMeta,
        drillId.isAcceptableOrUnknown(data['drill_id']!, _drillIdMeta),
      );
    }
    if (data.containsKey('step_index')) {
      context.handle(
        _stepIndexMeta,
        stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_stepIndexMeta);
    }
    if (data.containsKey('answers_json')) {
      context.handle(
        _answersJsonMeta,
        answersJson.isAcceptableOrUnknown(
          data['answers_json']!,
          _answersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_answersJsonMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveSessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveSessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      )!,
      drillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drill_id'],
      ),
      stepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_index'],
      )!,
      answersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answers_json'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
    );
  }

  @override
  $ActiveSessionTable createAlias(String alias) {
    return $ActiveSessionTable(attachedDatabase, alias);
  }
}

class ActiveSessionData extends DataClass
    implements Insertable<ActiveSessionData> {
  final int id;
  final String route;
  final String? drillId;
  final int stepIndex;
  final String answersJson;
  final DateTime startedAt;
  const ActiveSessionData({
    required this.id,
    required this.route,
    this.drillId,
    required this.stepIndex,
    required this.answersJson,
    required this.startedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['route'] = Variable<String>(route);
    if (!nullToAbsent || drillId != null) {
      map['drill_id'] = Variable<String>(drillId);
    }
    map['step_index'] = Variable<int>(stepIndex);
    map['answers_json'] = Variable<String>(answersJson);
    map['started_at'] = Variable<DateTime>(startedAt);
    return map;
  }

  ActiveSessionCompanion toCompanion(bool nullToAbsent) {
    return ActiveSessionCompanion(
      id: Value(id),
      route: Value(route),
      drillId: drillId == null && nullToAbsent
          ? const Value.absent()
          : Value(drillId),
      stepIndex: Value(stepIndex),
      answersJson: Value(answersJson),
      startedAt: Value(startedAt),
    );
  }

  factory ActiveSessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveSessionData(
      id: serializer.fromJson<int>(json['id']),
      route: serializer.fromJson<String>(json['route']),
      drillId: serializer.fromJson<String?>(json['drillId']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      answersJson: serializer.fromJson<String>(json['answersJson']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'route': serializer.toJson<String>(route),
      'drillId': serializer.toJson<String?>(drillId),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'answersJson': serializer.toJson<String>(answersJson),
      'startedAt': serializer.toJson<DateTime>(startedAt),
    };
  }

  ActiveSessionData copyWith({
    int? id,
    String? route,
    Value<String?> drillId = const Value.absent(),
    int? stepIndex,
    String? answersJson,
    DateTime? startedAt,
  }) => ActiveSessionData(
    id: id ?? this.id,
    route: route ?? this.route,
    drillId: drillId.present ? drillId.value : this.drillId,
    stepIndex: stepIndex ?? this.stepIndex,
    answersJson: answersJson ?? this.answersJson,
    startedAt: startedAt ?? this.startedAt,
  );
  ActiveSessionData copyWithCompanion(ActiveSessionCompanion data) {
    return ActiveSessionData(
      id: data.id.present ? data.id.value : this.id,
      route: data.route.present ? data.route.value : this.route,
      drillId: data.drillId.present ? data.drillId.value : this.drillId,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      answersJson: data.answersJson.present
          ? data.answersJson.value
          : this.answersJson,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionData(')
          ..write('id: $id, ')
          ..write('route: $route, ')
          ..write('drillId: $drillId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('answersJson: $answersJson, ')
          ..write('startedAt: $startedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, route, drillId, stepIndex, answersJson, startedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveSessionData &&
          other.id == this.id &&
          other.route == this.route &&
          other.drillId == this.drillId &&
          other.stepIndex == this.stepIndex &&
          other.answersJson == this.answersJson &&
          other.startedAt == this.startedAt);
}

class ActiveSessionCompanion extends UpdateCompanion<ActiveSessionData> {
  final Value<int> id;
  final Value<String> route;
  final Value<String?> drillId;
  final Value<int> stepIndex;
  final Value<String> answersJson;
  final Value<DateTime> startedAt;
  const ActiveSessionCompanion({
    this.id = const Value.absent(),
    this.route = const Value.absent(),
    this.drillId = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.answersJson = const Value.absent(),
    this.startedAt = const Value.absent(),
  });
  ActiveSessionCompanion.insert({
    this.id = const Value.absent(),
    required String route,
    this.drillId = const Value.absent(),
    required int stepIndex,
    required String answersJson,
    required DateTime startedAt,
  }) : route = Value(route),
       stepIndex = Value(stepIndex),
       answersJson = Value(answersJson),
       startedAt = Value(startedAt);
  static Insertable<ActiveSessionData> custom({
    Expression<int>? id,
    Expression<String>? route,
    Expression<String>? drillId,
    Expression<int>? stepIndex,
    Expression<String>? answersJson,
    Expression<DateTime>? startedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (route != null) 'route': route,
      if (drillId != null) 'drill_id': drillId,
      if (stepIndex != null) 'step_index': stepIndex,
      if (answersJson != null) 'answers_json': answersJson,
      if (startedAt != null) 'started_at': startedAt,
    });
  }

  ActiveSessionCompanion copyWith({
    Value<int>? id,
    Value<String>? route,
    Value<String?>? drillId,
    Value<int>? stepIndex,
    Value<String>? answersJson,
    Value<DateTime>? startedAt,
  }) {
    return ActiveSessionCompanion(
      id: id ?? this.id,
      route: route ?? this.route,
      drillId: drillId ?? this.drillId,
      stepIndex: stepIndex ?? this.stepIndex,
      answersJson: answersJson ?? this.answersJson,
      startedAt: startedAt ?? this.startedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (drillId.present) {
      map['drill_id'] = Variable<String>(drillId.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (answersJson.present) {
      map['answers_json'] = Variable<String>(answersJson.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionCompanion(')
          ..write('id: $id, ')
          ..write('route: $route, ')
          ..write('drillId: $drillId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('answersJson: $answersJson, ')
          ..write('startedAt: $startedAt')
          ..write(')'))
        .toString();
  }
}

class $PlacementResultsTable extends PlacementResults
    with TableInfo<$PlacementResultsTable, PlacementResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlacementResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _scoreByAreaJsonMeta = const VerificationMeta(
    'scoreByAreaJson',
  );
  @override
  late final GeneratedColumn<String> scoreByAreaJson = GeneratedColumn<String>(
    'score_by_area_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _suggestedModuleIdMeta = const VerificationMeta(
    'suggestedModuleId',
  );
  @override
  late final GeneratedColumn<String> suggestedModuleId =
      GeneratedColumn<String>(
        'suggested_module_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scoreByAreaJson,
    suggestedModuleId,
    takenAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'placement_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlacementResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('score_by_area_json')) {
      context.handle(
        _scoreByAreaJsonMeta,
        scoreByAreaJson.isAcceptableOrUnknown(
          data['score_by_area_json']!,
          _scoreByAreaJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scoreByAreaJsonMeta);
    }
    if (data.containsKey('suggested_module_id')) {
      context.handle(
        _suggestedModuleIdMeta,
        suggestedModuleId.isAcceptableOrUnknown(
          data['suggested_module_id']!,
          _suggestedModuleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_suggestedModuleIdMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlacementResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlacementResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      scoreByAreaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_by_area_json'],
      )!,
      suggestedModuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}suggested_module_id'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
    );
  }

  @override
  $PlacementResultsTable createAlias(String alias) {
    return $PlacementResultsTable(attachedDatabase, alias);
  }
}

class PlacementResult extends DataClass implements Insertable<PlacementResult> {
  final int id;
  final String scoreByAreaJson;
  final String suggestedModuleId;
  final DateTime takenAt;
  const PlacementResult({
    required this.id,
    required this.scoreByAreaJson,
    required this.suggestedModuleId,
    required this.takenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['score_by_area_json'] = Variable<String>(scoreByAreaJson);
    map['suggested_module_id'] = Variable<String>(suggestedModuleId);
    map['taken_at'] = Variable<DateTime>(takenAt);
    return map;
  }

  PlacementResultsCompanion toCompanion(bool nullToAbsent) {
    return PlacementResultsCompanion(
      id: Value(id),
      scoreByAreaJson: Value(scoreByAreaJson),
      suggestedModuleId: Value(suggestedModuleId),
      takenAt: Value(takenAt),
    );
  }

  factory PlacementResult.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlacementResult(
      id: serializer.fromJson<int>(json['id']),
      scoreByAreaJson: serializer.fromJson<String>(json['scoreByAreaJson']),
      suggestedModuleId: serializer.fromJson<String>(json['suggestedModuleId']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'scoreByAreaJson': serializer.toJson<String>(scoreByAreaJson),
      'suggestedModuleId': serializer.toJson<String>(suggestedModuleId),
      'takenAt': serializer.toJson<DateTime>(takenAt),
    };
  }

  PlacementResult copyWith({
    int? id,
    String? scoreByAreaJson,
    String? suggestedModuleId,
    DateTime? takenAt,
  }) => PlacementResult(
    id: id ?? this.id,
    scoreByAreaJson: scoreByAreaJson ?? this.scoreByAreaJson,
    suggestedModuleId: suggestedModuleId ?? this.suggestedModuleId,
    takenAt: takenAt ?? this.takenAt,
  );
  PlacementResult copyWithCompanion(PlacementResultsCompanion data) {
    return PlacementResult(
      id: data.id.present ? data.id.value : this.id,
      scoreByAreaJson: data.scoreByAreaJson.present
          ? data.scoreByAreaJson.value
          : this.scoreByAreaJson,
      suggestedModuleId: data.suggestedModuleId.present
          ? data.suggestedModuleId.value
          : this.suggestedModuleId,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlacementResult(')
          ..write('id: $id, ')
          ..write('scoreByAreaJson: $scoreByAreaJson, ')
          ..write('suggestedModuleId: $suggestedModuleId, ')
          ..write('takenAt: $takenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scoreByAreaJson, suggestedModuleId, takenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlacementResult &&
          other.id == this.id &&
          other.scoreByAreaJson == this.scoreByAreaJson &&
          other.suggestedModuleId == this.suggestedModuleId &&
          other.takenAt == this.takenAt);
}

class PlacementResultsCompanion extends UpdateCompanion<PlacementResult> {
  final Value<int> id;
  final Value<String> scoreByAreaJson;
  final Value<String> suggestedModuleId;
  final Value<DateTime> takenAt;
  const PlacementResultsCompanion({
    this.id = const Value.absent(),
    this.scoreByAreaJson = const Value.absent(),
    this.suggestedModuleId = const Value.absent(),
    this.takenAt = const Value.absent(),
  });
  PlacementResultsCompanion.insert({
    this.id = const Value.absent(),
    required String scoreByAreaJson,
    required String suggestedModuleId,
    required DateTime takenAt,
  }) : scoreByAreaJson = Value(scoreByAreaJson),
       suggestedModuleId = Value(suggestedModuleId),
       takenAt = Value(takenAt);
  static Insertable<PlacementResult> custom({
    Expression<int>? id,
    Expression<String>? scoreByAreaJson,
    Expression<String>? suggestedModuleId,
    Expression<DateTime>? takenAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scoreByAreaJson != null) 'score_by_area_json': scoreByAreaJson,
      if (suggestedModuleId != null) 'suggested_module_id': suggestedModuleId,
      if (takenAt != null) 'taken_at': takenAt,
    });
  }

  PlacementResultsCompanion copyWith({
    Value<int>? id,
    Value<String>? scoreByAreaJson,
    Value<String>? suggestedModuleId,
    Value<DateTime>? takenAt,
  }) {
    return PlacementResultsCompanion(
      id: id ?? this.id,
      scoreByAreaJson: scoreByAreaJson ?? this.scoreByAreaJson,
      suggestedModuleId: suggestedModuleId ?? this.suggestedModuleId,
      takenAt: takenAt ?? this.takenAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (scoreByAreaJson.present) {
      map['score_by_area_json'] = Variable<String>(scoreByAreaJson.value);
    }
    if (suggestedModuleId.present) {
      map['suggested_module_id'] = Variable<String>(suggestedModuleId.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlacementResultsCompanion(')
          ..write('id: $id, ')
          ..write('scoreByAreaJson: $scoreByAreaJson, ')
          ..write('suggestedModuleId: $suggestedModuleId, ')
          ..write('takenAt: $takenAt')
          ..write(')'))
        .toString();
  }
}

class $UserPrefsTable extends UserPrefs
    with TableInfo<$UserPrefsTable, UserPref> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPrefsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _onboardingDoneMeta = const VerificationMeta(
    'onboardingDone',
  );
  @override
  late final GeneratedColumn<bool> onboardingDone = GeneratedColumn<bool>(
    'onboarding_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_done" IN (0, 1))',
    ),
  );
  static const VerificationMeta _disclaimerAcceptedAtMeta =
      const VerificationMeta('disclaimerAcceptedAt');
  @override
  late final GeneratedColumn<DateTime> disclaimerAcceptedAt =
      GeneratedColumn<DateTime>(
        'disclaimer_accepted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fno18ConfirmedAtMeta = const VerificationMeta(
    'fno18ConfirmedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fno18ConfirmedAt =
      GeneratedColumn<DateTime>(
        'fno18_confirmed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dailyGoalMinMeta = const VerificationMeta(
    'dailyGoalMin',
  );
  @override
  late final GeneratedColumn<int> dailyGoalMin = GeneratedColumn<int>(
    'daily_goal_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _suggestedStartModuleIdMeta =
      const VerificationMeta('suggestedStartModuleId');
  @override
  late final GeneratedColumn<String> suggestedStartModuleId =
      GeneratedColumn<String>(
        'suggested_start_module_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hapticsOnMeta = const VerificationMeta(
    'hapticsOn',
  );
  @override
  late final GeneratedColumn<bool> hapticsOn = GeneratedColumn<bool>(
    'haptics_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics_on" IN (0, 1))',
    ),
  );
  static const VerificationMeta _reduceMotionFollowSystemMeta =
      const VerificationMeta('reduceMotionFollowSystem');
  @override
  late final GeneratedColumn<bool> reduceMotionFollowSystem =
      GeneratedColumn<bool>(
        'reduce_motion_follow_system',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("reduce_motion_follow_system" IN (0, 1))',
        ),
      );
  static const VerificationMeta _notificationsOnMeta = const VerificationMeta(
    'notificationsOn',
  );
  @override
  late final GeneratedColumn<bool> notificationsOn = GeneratedColumn<bool>(
    'notifications_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_on" IN (0, 1))',
    ),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _analyticsOptOutMeta = const VerificationMeta(
    'analyticsOptOut',
  );
  @override
  late final GeneratedColumn<bool> analyticsOptOut = GeneratedColumn<bool>(
    'analytics_opt_out',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("analytics_opt_out" IN (0, 1))',
    ),
  );
  static const VerificationMeta _crashReportsOptOutMeta =
      const VerificationMeta('crashReportsOptOut');
  @override
  late final GeneratedColumn<bool> crashReportsOptOut = GeneratedColumn<bool>(
    'crash_reports_opt_out',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("crash_reports_opt_out" IN (0, 1))',
    ),
  );
  static const VerificationMeta _courseCompletedMeta = const VerificationMeta(
    'courseCompleted',
  );
  @override
  late final GeneratedColumn<bool> courseCompleted = GeneratedColumn<bool>(
    'course_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("course_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _capstoneCompletedMeta = const VerificationMeta(
    'capstoneCompleted',
  );
  @override
  late final GeneratedColumn<bool> capstoneCompleted = GeneratedColumn<bool>(
    'capstone_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("capstone_completed" IN (0, 1))',
    ),
  );
  static const VerificationMeta _contentPackVersionsJsonMeta =
      const VerificationMeta('contentPackVersionsJson');
  @override
  late final GeneratedColumn<String> contentPackVersionsJson =
      GeneratedColumn<String>(
        'content_pack_versions_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _schemaNoteMeta = const VerificationMeta(
    'schemaNote',
  );
  @override
  late final GeneratedColumn<String> schemaNote = GeneratedColumn<String>(
    'schema_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    onboardingDone,
    disclaimerAcceptedAt,
    fno18ConfirmedAt,
    dailyGoalMin,
    suggestedStartModuleId,
    themeMode,
    hapticsOn,
    reduceMotionFollowSystem,
    notificationsOn,
    reminderTime,
    analyticsOptOut,
    crashReportsOptOut,
    courseCompleted,
    capstoneCompleted,
    contentPackVersionsJson,
    schemaNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_prefs';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPref> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarding_done')) {
      context.handle(
        _onboardingDoneMeta,
        onboardingDone.isAcceptableOrUnknown(
          data['onboarding_done']!,
          _onboardingDoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_onboardingDoneMeta);
    }
    if (data.containsKey('disclaimer_accepted_at')) {
      context.handle(
        _disclaimerAcceptedAtMeta,
        disclaimerAcceptedAt.isAcceptableOrUnknown(
          data['disclaimer_accepted_at']!,
          _disclaimerAcceptedAtMeta,
        ),
      );
    }
    if (data.containsKey('fno18_confirmed_at')) {
      context.handle(
        _fno18ConfirmedAtMeta,
        fno18ConfirmedAt.isAcceptableOrUnknown(
          data['fno18_confirmed_at']!,
          _fno18ConfirmedAtMeta,
        ),
      );
    }
    if (data.containsKey('daily_goal_min')) {
      context.handle(
        _dailyGoalMinMeta,
        dailyGoalMin.isAcceptableOrUnknown(
          data['daily_goal_min']!,
          _dailyGoalMinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyGoalMinMeta);
    }
    if (data.containsKey('suggested_start_module_id')) {
      context.handle(
        _suggestedStartModuleIdMeta,
        suggestedStartModuleId.isAcceptableOrUnknown(
          data['suggested_start_module_id']!,
          _suggestedStartModuleIdMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    } else if (isInserting) {
      context.missing(_themeModeMeta);
    }
    if (data.containsKey('haptics_on')) {
      context.handle(
        _hapticsOnMeta,
        hapticsOn.isAcceptableOrUnknown(data['haptics_on']!, _hapticsOnMeta),
      );
    } else if (isInserting) {
      context.missing(_hapticsOnMeta);
    }
    if (data.containsKey('reduce_motion_follow_system')) {
      context.handle(
        _reduceMotionFollowSystemMeta,
        reduceMotionFollowSystem.isAcceptableOrUnknown(
          data['reduce_motion_follow_system']!,
          _reduceMotionFollowSystemMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reduceMotionFollowSystemMeta);
    }
    if (data.containsKey('notifications_on')) {
      context.handle(
        _notificationsOnMeta,
        notificationsOn.isAcceptableOrUnknown(
          data['notifications_on']!,
          _notificationsOnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationsOnMeta);
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTimeMeta);
    }
    if (data.containsKey('analytics_opt_out')) {
      context.handle(
        _analyticsOptOutMeta,
        analyticsOptOut.isAcceptableOrUnknown(
          data['analytics_opt_out']!,
          _analyticsOptOutMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_analyticsOptOutMeta);
    }
    if (data.containsKey('crash_reports_opt_out')) {
      context.handle(
        _crashReportsOptOutMeta,
        crashReportsOptOut.isAcceptableOrUnknown(
          data['crash_reports_opt_out']!,
          _crashReportsOptOutMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_crashReportsOptOutMeta);
    }
    if (data.containsKey('course_completed')) {
      context.handle(
        _courseCompletedMeta,
        courseCompleted.isAcceptableOrUnknown(
          data['course_completed']!,
          _courseCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_courseCompletedMeta);
    }
    if (data.containsKey('capstone_completed')) {
      context.handle(
        _capstoneCompletedMeta,
        capstoneCompleted.isAcceptableOrUnknown(
          data['capstone_completed']!,
          _capstoneCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_capstoneCompletedMeta);
    }
    if (data.containsKey('content_pack_versions_json')) {
      context.handle(
        _contentPackVersionsJsonMeta,
        contentPackVersionsJson.isAcceptableOrUnknown(
          data['content_pack_versions_json']!,
          _contentPackVersionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentPackVersionsJsonMeta);
    }
    if (data.containsKey('schema_note')) {
      context.handle(
        _schemaNoteMeta,
        schemaNote.isAcceptableOrUnknown(data['schema_note']!, _schemaNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_schemaNoteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPref map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPref(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      onboardingDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_done'],
      )!,
      disclaimerAcceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}disclaimer_accepted_at'],
      ),
      fno18ConfirmedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fno18_confirmed_at'],
      ),
      dailyGoalMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_goal_min'],
      )!,
      suggestedStartModuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}suggested_start_module_id'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      hapticsOn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics_on'],
      )!,
      reduceMotionFollowSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduce_motion_follow_system'],
      )!,
      notificationsOn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_on'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      )!,
      analyticsOptOut: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}analytics_opt_out'],
      )!,
      crashReportsOptOut: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}crash_reports_opt_out'],
      )!,
      courseCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}course_completed'],
      )!,
      capstoneCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}capstone_completed'],
      )!,
      contentPackVersionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_pack_versions_json'],
      )!,
      schemaNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schema_note'],
      )!,
    );
  }

  @override
  $UserPrefsTable createAlias(String alias) {
    return $UserPrefsTable(attachedDatabase, alias);
  }
}

class UserPref extends DataClass implements Insertable<UserPref> {
  final int id;
  final bool onboardingDone;
  final DateTime? disclaimerAcceptedAt;
  final DateTime? fno18ConfirmedAt;
  final int dailyGoalMin;
  final String? suggestedStartModuleId;
  final String themeMode;
  final bool hapticsOn;
  final bool reduceMotionFollowSystem;
  final bool notificationsOn;
  final String reminderTime;
  final bool analyticsOptOut;
  final bool crashReportsOptOut;
  final bool courseCompleted;
  final bool capstoneCompleted;
  final String contentPackVersionsJson;
  final String schemaNote;
  const UserPref({
    required this.id,
    required this.onboardingDone,
    this.disclaimerAcceptedAt,
    this.fno18ConfirmedAt,
    required this.dailyGoalMin,
    this.suggestedStartModuleId,
    required this.themeMode,
    required this.hapticsOn,
    required this.reduceMotionFollowSystem,
    required this.notificationsOn,
    required this.reminderTime,
    required this.analyticsOptOut,
    required this.crashReportsOptOut,
    required this.courseCompleted,
    required this.capstoneCompleted,
    required this.contentPackVersionsJson,
    required this.schemaNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['onboarding_done'] = Variable<bool>(onboardingDone);
    if (!nullToAbsent || disclaimerAcceptedAt != null) {
      map['disclaimer_accepted_at'] = Variable<DateTime>(disclaimerAcceptedAt);
    }
    if (!nullToAbsent || fno18ConfirmedAt != null) {
      map['fno18_confirmed_at'] = Variable<DateTime>(fno18ConfirmedAt);
    }
    map['daily_goal_min'] = Variable<int>(dailyGoalMin);
    if (!nullToAbsent || suggestedStartModuleId != null) {
      map['suggested_start_module_id'] = Variable<String>(
        suggestedStartModuleId,
      );
    }
    map['theme_mode'] = Variable<String>(themeMode);
    map['haptics_on'] = Variable<bool>(hapticsOn);
    map['reduce_motion_follow_system'] = Variable<bool>(
      reduceMotionFollowSystem,
    );
    map['notifications_on'] = Variable<bool>(notificationsOn);
    map['reminder_time'] = Variable<String>(reminderTime);
    map['analytics_opt_out'] = Variable<bool>(analyticsOptOut);
    map['crash_reports_opt_out'] = Variable<bool>(crashReportsOptOut);
    map['course_completed'] = Variable<bool>(courseCompleted);
    map['capstone_completed'] = Variable<bool>(capstoneCompleted);
    map['content_pack_versions_json'] = Variable<String>(
      contentPackVersionsJson,
    );
    map['schema_note'] = Variable<String>(schemaNote);
    return map;
  }

  UserPrefsCompanion toCompanion(bool nullToAbsent) {
    return UserPrefsCompanion(
      id: Value(id),
      onboardingDone: Value(onboardingDone),
      disclaimerAcceptedAt: disclaimerAcceptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(disclaimerAcceptedAt),
      fno18ConfirmedAt: fno18ConfirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fno18ConfirmedAt),
      dailyGoalMin: Value(dailyGoalMin),
      suggestedStartModuleId: suggestedStartModuleId == null && nullToAbsent
          ? const Value.absent()
          : Value(suggestedStartModuleId),
      themeMode: Value(themeMode),
      hapticsOn: Value(hapticsOn),
      reduceMotionFollowSystem: Value(reduceMotionFollowSystem),
      notificationsOn: Value(notificationsOn),
      reminderTime: Value(reminderTime),
      analyticsOptOut: Value(analyticsOptOut),
      crashReportsOptOut: Value(crashReportsOptOut),
      courseCompleted: Value(courseCompleted),
      capstoneCompleted: Value(capstoneCompleted),
      contentPackVersionsJson: Value(contentPackVersionsJson),
      schemaNote: Value(schemaNote),
    );
  }

  factory UserPref.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPref(
      id: serializer.fromJson<int>(json['id']),
      onboardingDone: serializer.fromJson<bool>(json['onboardingDone']),
      disclaimerAcceptedAt: serializer.fromJson<DateTime?>(
        json['disclaimerAcceptedAt'],
      ),
      fno18ConfirmedAt: serializer.fromJson<DateTime?>(
        json['fno18ConfirmedAt'],
      ),
      dailyGoalMin: serializer.fromJson<int>(json['dailyGoalMin']),
      suggestedStartModuleId: serializer.fromJson<String?>(
        json['suggestedStartModuleId'],
      ),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      hapticsOn: serializer.fromJson<bool>(json['hapticsOn']),
      reduceMotionFollowSystem: serializer.fromJson<bool>(
        json['reduceMotionFollowSystem'],
      ),
      notificationsOn: serializer.fromJson<bool>(json['notificationsOn']),
      reminderTime: serializer.fromJson<String>(json['reminderTime']),
      analyticsOptOut: serializer.fromJson<bool>(json['analyticsOptOut']),
      crashReportsOptOut: serializer.fromJson<bool>(json['crashReportsOptOut']),
      courseCompleted: serializer.fromJson<bool>(json['courseCompleted']),
      capstoneCompleted: serializer.fromJson<bool>(json['capstoneCompleted']),
      contentPackVersionsJson: serializer.fromJson<String>(
        json['contentPackVersionsJson'],
      ),
      schemaNote: serializer.fromJson<String>(json['schemaNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'onboardingDone': serializer.toJson<bool>(onboardingDone),
      'disclaimerAcceptedAt': serializer.toJson<DateTime?>(
        disclaimerAcceptedAt,
      ),
      'fno18ConfirmedAt': serializer.toJson<DateTime?>(fno18ConfirmedAt),
      'dailyGoalMin': serializer.toJson<int>(dailyGoalMin),
      'suggestedStartModuleId': serializer.toJson<String?>(
        suggestedStartModuleId,
      ),
      'themeMode': serializer.toJson<String>(themeMode),
      'hapticsOn': serializer.toJson<bool>(hapticsOn),
      'reduceMotionFollowSystem': serializer.toJson<bool>(
        reduceMotionFollowSystem,
      ),
      'notificationsOn': serializer.toJson<bool>(notificationsOn),
      'reminderTime': serializer.toJson<String>(reminderTime),
      'analyticsOptOut': serializer.toJson<bool>(analyticsOptOut),
      'crashReportsOptOut': serializer.toJson<bool>(crashReportsOptOut),
      'courseCompleted': serializer.toJson<bool>(courseCompleted),
      'capstoneCompleted': serializer.toJson<bool>(capstoneCompleted),
      'contentPackVersionsJson': serializer.toJson<String>(
        contentPackVersionsJson,
      ),
      'schemaNote': serializer.toJson<String>(schemaNote),
    };
  }

  UserPref copyWith({
    int? id,
    bool? onboardingDone,
    Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
    Value<DateTime?> fno18ConfirmedAt = const Value.absent(),
    int? dailyGoalMin,
    Value<String?> suggestedStartModuleId = const Value.absent(),
    String? themeMode,
    bool? hapticsOn,
    bool? reduceMotionFollowSystem,
    bool? notificationsOn,
    String? reminderTime,
    bool? analyticsOptOut,
    bool? crashReportsOptOut,
    bool? courseCompleted,
    bool? capstoneCompleted,
    String? contentPackVersionsJson,
    String? schemaNote,
  }) => UserPref(
    id: id ?? this.id,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    disclaimerAcceptedAt: disclaimerAcceptedAt.present
        ? disclaimerAcceptedAt.value
        : this.disclaimerAcceptedAt,
    fno18ConfirmedAt: fno18ConfirmedAt.present
        ? fno18ConfirmedAt.value
        : this.fno18ConfirmedAt,
    dailyGoalMin: dailyGoalMin ?? this.dailyGoalMin,
    suggestedStartModuleId: suggestedStartModuleId.present
        ? suggestedStartModuleId.value
        : this.suggestedStartModuleId,
    themeMode: themeMode ?? this.themeMode,
    hapticsOn: hapticsOn ?? this.hapticsOn,
    reduceMotionFollowSystem:
        reduceMotionFollowSystem ?? this.reduceMotionFollowSystem,
    notificationsOn: notificationsOn ?? this.notificationsOn,
    reminderTime: reminderTime ?? this.reminderTime,
    analyticsOptOut: analyticsOptOut ?? this.analyticsOptOut,
    crashReportsOptOut: crashReportsOptOut ?? this.crashReportsOptOut,
    courseCompleted: courseCompleted ?? this.courseCompleted,
    capstoneCompleted: capstoneCompleted ?? this.capstoneCompleted,
    contentPackVersionsJson:
        contentPackVersionsJson ?? this.contentPackVersionsJson,
    schemaNote: schemaNote ?? this.schemaNote,
  );
  UserPref copyWithCompanion(UserPrefsCompanion data) {
    return UserPref(
      id: data.id.present ? data.id.value : this.id,
      onboardingDone: data.onboardingDone.present
          ? data.onboardingDone.value
          : this.onboardingDone,
      disclaimerAcceptedAt: data.disclaimerAcceptedAt.present
          ? data.disclaimerAcceptedAt.value
          : this.disclaimerAcceptedAt,
      fno18ConfirmedAt: data.fno18ConfirmedAt.present
          ? data.fno18ConfirmedAt.value
          : this.fno18ConfirmedAt,
      dailyGoalMin: data.dailyGoalMin.present
          ? data.dailyGoalMin.value
          : this.dailyGoalMin,
      suggestedStartModuleId: data.suggestedStartModuleId.present
          ? data.suggestedStartModuleId.value
          : this.suggestedStartModuleId,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      hapticsOn: data.hapticsOn.present ? data.hapticsOn.value : this.hapticsOn,
      reduceMotionFollowSystem: data.reduceMotionFollowSystem.present
          ? data.reduceMotionFollowSystem.value
          : this.reduceMotionFollowSystem,
      notificationsOn: data.notificationsOn.present
          ? data.notificationsOn.value
          : this.notificationsOn,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      analyticsOptOut: data.analyticsOptOut.present
          ? data.analyticsOptOut.value
          : this.analyticsOptOut,
      crashReportsOptOut: data.crashReportsOptOut.present
          ? data.crashReportsOptOut.value
          : this.crashReportsOptOut,
      courseCompleted: data.courseCompleted.present
          ? data.courseCompleted.value
          : this.courseCompleted,
      capstoneCompleted: data.capstoneCompleted.present
          ? data.capstoneCompleted.value
          : this.capstoneCompleted,
      contentPackVersionsJson: data.contentPackVersionsJson.present
          ? data.contentPackVersionsJson.value
          : this.contentPackVersionsJson,
      schemaNote: data.schemaNote.present
          ? data.schemaNote.value
          : this.schemaNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPref(')
          ..write('id: $id, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('disclaimerAcceptedAt: $disclaimerAcceptedAt, ')
          ..write('fno18ConfirmedAt: $fno18ConfirmedAt, ')
          ..write('dailyGoalMin: $dailyGoalMin, ')
          ..write('suggestedStartModuleId: $suggestedStartModuleId, ')
          ..write('themeMode: $themeMode, ')
          ..write('hapticsOn: $hapticsOn, ')
          ..write('reduceMotionFollowSystem: $reduceMotionFollowSystem, ')
          ..write('notificationsOn: $notificationsOn, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('analyticsOptOut: $analyticsOptOut, ')
          ..write('crashReportsOptOut: $crashReportsOptOut, ')
          ..write('courseCompleted: $courseCompleted, ')
          ..write('capstoneCompleted: $capstoneCompleted, ')
          ..write('contentPackVersionsJson: $contentPackVersionsJson, ')
          ..write('schemaNote: $schemaNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    onboardingDone,
    disclaimerAcceptedAt,
    fno18ConfirmedAt,
    dailyGoalMin,
    suggestedStartModuleId,
    themeMode,
    hapticsOn,
    reduceMotionFollowSystem,
    notificationsOn,
    reminderTime,
    analyticsOptOut,
    crashReportsOptOut,
    courseCompleted,
    capstoneCompleted,
    contentPackVersionsJson,
    schemaNote,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPref &&
          other.id == this.id &&
          other.onboardingDone == this.onboardingDone &&
          other.disclaimerAcceptedAt == this.disclaimerAcceptedAt &&
          other.fno18ConfirmedAt == this.fno18ConfirmedAt &&
          other.dailyGoalMin == this.dailyGoalMin &&
          other.suggestedStartModuleId == this.suggestedStartModuleId &&
          other.themeMode == this.themeMode &&
          other.hapticsOn == this.hapticsOn &&
          other.reduceMotionFollowSystem == this.reduceMotionFollowSystem &&
          other.notificationsOn == this.notificationsOn &&
          other.reminderTime == this.reminderTime &&
          other.analyticsOptOut == this.analyticsOptOut &&
          other.crashReportsOptOut == this.crashReportsOptOut &&
          other.courseCompleted == this.courseCompleted &&
          other.capstoneCompleted == this.capstoneCompleted &&
          other.contentPackVersionsJson == this.contentPackVersionsJson &&
          other.schemaNote == this.schemaNote);
}

class UserPrefsCompanion extends UpdateCompanion<UserPref> {
  final Value<int> id;
  final Value<bool> onboardingDone;
  final Value<DateTime?> disclaimerAcceptedAt;
  final Value<DateTime?> fno18ConfirmedAt;
  final Value<int> dailyGoalMin;
  final Value<String?> suggestedStartModuleId;
  final Value<String> themeMode;
  final Value<bool> hapticsOn;
  final Value<bool> reduceMotionFollowSystem;
  final Value<bool> notificationsOn;
  final Value<String> reminderTime;
  final Value<bool> analyticsOptOut;
  final Value<bool> crashReportsOptOut;
  final Value<bool> courseCompleted;
  final Value<bool> capstoneCompleted;
  final Value<String> contentPackVersionsJson;
  final Value<String> schemaNote;
  const UserPrefsCompanion({
    this.id = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.disclaimerAcceptedAt = const Value.absent(),
    this.fno18ConfirmedAt = const Value.absent(),
    this.dailyGoalMin = const Value.absent(),
    this.suggestedStartModuleId = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.hapticsOn = const Value.absent(),
    this.reduceMotionFollowSystem = const Value.absent(),
    this.notificationsOn = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.analyticsOptOut = const Value.absent(),
    this.crashReportsOptOut = const Value.absent(),
    this.courseCompleted = const Value.absent(),
    this.capstoneCompleted = const Value.absent(),
    this.contentPackVersionsJson = const Value.absent(),
    this.schemaNote = const Value.absent(),
  });
  UserPrefsCompanion.insert({
    this.id = const Value.absent(),
    required bool onboardingDone,
    this.disclaimerAcceptedAt = const Value.absent(),
    this.fno18ConfirmedAt = const Value.absent(),
    required int dailyGoalMin,
    this.suggestedStartModuleId = const Value.absent(),
    required String themeMode,
    required bool hapticsOn,
    required bool reduceMotionFollowSystem,
    required bool notificationsOn,
    required String reminderTime,
    required bool analyticsOptOut,
    required bool crashReportsOptOut,
    required bool courseCompleted,
    required bool capstoneCompleted,
    required String contentPackVersionsJson,
    required String schemaNote,
  }) : onboardingDone = Value(onboardingDone),
       dailyGoalMin = Value(dailyGoalMin),
       themeMode = Value(themeMode),
       hapticsOn = Value(hapticsOn),
       reduceMotionFollowSystem = Value(reduceMotionFollowSystem),
       notificationsOn = Value(notificationsOn),
       reminderTime = Value(reminderTime),
       analyticsOptOut = Value(analyticsOptOut),
       crashReportsOptOut = Value(crashReportsOptOut),
       courseCompleted = Value(courseCompleted),
       capstoneCompleted = Value(capstoneCompleted),
       contentPackVersionsJson = Value(contentPackVersionsJson),
       schemaNote = Value(schemaNote);
  static Insertable<UserPref> custom({
    Expression<int>? id,
    Expression<bool>? onboardingDone,
    Expression<DateTime>? disclaimerAcceptedAt,
    Expression<DateTime>? fno18ConfirmedAt,
    Expression<int>? dailyGoalMin,
    Expression<String>? suggestedStartModuleId,
    Expression<String>? themeMode,
    Expression<bool>? hapticsOn,
    Expression<bool>? reduceMotionFollowSystem,
    Expression<bool>? notificationsOn,
    Expression<String>? reminderTime,
    Expression<bool>? analyticsOptOut,
    Expression<bool>? crashReportsOptOut,
    Expression<bool>? courseCompleted,
    Expression<bool>? capstoneCompleted,
    Expression<String>? contentPackVersionsJson,
    Expression<String>? schemaNote,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboardingDone != null) 'onboarding_done': onboardingDone,
      if (disclaimerAcceptedAt != null)
        'disclaimer_accepted_at': disclaimerAcceptedAt,
      if (fno18ConfirmedAt != null) 'fno18_confirmed_at': fno18ConfirmedAt,
      if (dailyGoalMin != null) 'daily_goal_min': dailyGoalMin,
      if (suggestedStartModuleId != null)
        'suggested_start_module_id': suggestedStartModuleId,
      if (themeMode != null) 'theme_mode': themeMode,
      if (hapticsOn != null) 'haptics_on': hapticsOn,
      if (reduceMotionFollowSystem != null)
        'reduce_motion_follow_system': reduceMotionFollowSystem,
      if (notificationsOn != null) 'notifications_on': notificationsOn,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (analyticsOptOut != null) 'analytics_opt_out': analyticsOptOut,
      if (crashReportsOptOut != null)
        'crash_reports_opt_out': crashReportsOptOut,
      if (courseCompleted != null) 'course_completed': courseCompleted,
      if (capstoneCompleted != null) 'capstone_completed': capstoneCompleted,
      if (contentPackVersionsJson != null)
        'content_pack_versions_json': contentPackVersionsJson,
      if (schemaNote != null) 'schema_note': schemaNote,
    });
  }

  UserPrefsCompanion copyWith({
    Value<int>? id,
    Value<bool>? onboardingDone,
    Value<DateTime?>? disclaimerAcceptedAt,
    Value<DateTime?>? fno18ConfirmedAt,
    Value<int>? dailyGoalMin,
    Value<String?>? suggestedStartModuleId,
    Value<String>? themeMode,
    Value<bool>? hapticsOn,
    Value<bool>? reduceMotionFollowSystem,
    Value<bool>? notificationsOn,
    Value<String>? reminderTime,
    Value<bool>? analyticsOptOut,
    Value<bool>? crashReportsOptOut,
    Value<bool>? courseCompleted,
    Value<bool>? capstoneCompleted,
    Value<String>? contentPackVersionsJson,
    Value<String>? schemaNote,
  }) {
    return UserPrefsCompanion(
      id: id ?? this.id,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      disclaimerAcceptedAt: disclaimerAcceptedAt ?? this.disclaimerAcceptedAt,
      fno18ConfirmedAt: fno18ConfirmedAt ?? this.fno18ConfirmedAt,
      dailyGoalMin: dailyGoalMin ?? this.dailyGoalMin,
      suggestedStartModuleId:
          suggestedStartModuleId ?? this.suggestedStartModuleId,
      themeMode: themeMode ?? this.themeMode,
      hapticsOn: hapticsOn ?? this.hapticsOn,
      reduceMotionFollowSystem:
          reduceMotionFollowSystem ?? this.reduceMotionFollowSystem,
      notificationsOn: notificationsOn ?? this.notificationsOn,
      reminderTime: reminderTime ?? this.reminderTime,
      analyticsOptOut: analyticsOptOut ?? this.analyticsOptOut,
      crashReportsOptOut: crashReportsOptOut ?? this.crashReportsOptOut,
      courseCompleted: courseCompleted ?? this.courseCompleted,
      capstoneCompleted: capstoneCompleted ?? this.capstoneCompleted,
      contentPackVersionsJson:
          contentPackVersionsJson ?? this.contentPackVersionsJson,
      schemaNote: schemaNote ?? this.schemaNote,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboardingDone.present) {
      map['onboarding_done'] = Variable<bool>(onboardingDone.value);
    }
    if (disclaimerAcceptedAt.present) {
      map['disclaimer_accepted_at'] = Variable<DateTime>(
        disclaimerAcceptedAt.value,
      );
    }
    if (fno18ConfirmedAt.present) {
      map['fno18_confirmed_at'] = Variable<DateTime>(fno18ConfirmedAt.value);
    }
    if (dailyGoalMin.present) {
      map['daily_goal_min'] = Variable<int>(dailyGoalMin.value);
    }
    if (suggestedStartModuleId.present) {
      map['suggested_start_module_id'] = Variable<String>(
        suggestedStartModuleId.value,
      );
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (hapticsOn.present) {
      map['haptics_on'] = Variable<bool>(hapticsOn.value);
    }
    if (reduceMotionFollowSystem.present) {
      map['reduce_motion_follow_system'] = Variable<bool>(
        reduceMotionFollowSystem.value,
      );
    }
    if (notificationsOn.present) {
      map['notifications_on'] = Variable<bool>(notificationsOn.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (analyticsOptOut.present) {
      map['analytics_opt_out'] = Variable<bool>(analyticsOptOut.value);
    }
    if (crashReportsOptOut.present) {
      map['crash_reports_opt_out'] = Variable<bool>(crashReportsOptOut.value);
    }
    if (courseCompleted.present) {
      map['course_completed'] = Variable<bool>(courseCompleted.value);
    }
    if (capstoneCompleted.present) {
      map['capstone_completed'] = Variable<bool>(capstoneCompleted.value);
    }
    if (contentPackVersionsJson.present) {
      map['content_pack_versions_json'] = Variable<String>(
        contentPackVersionsJson.value,
      );
    }
    if (schemaNote.present) {
      map['schema_note'] = Variable<String>(schemaNote.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPrefsCompanion(')
          ..write('id: $id, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('disclaimerAcceptedAt: $disclaimerAcceptedAt, ')
          ..write('fno18ConfirmedAt: $fno18ConfirmedAt, ')
          ..write('dailyGoalMin: $dailyGoalMin, ')
          ..write('suggestedStartModuleId: $suggestedStartModuleId, ')
          ..write('themeMode: $themeMode, ')
          ..write('hapticsOn: $hapticsOn, ')
          ..write('reduceMotionFollowSystem: $reduceMotionFollowSystem, ')
          ..write('notificationsOn: $notificationsOn, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('analyticsOptOut: $analyticsOptOut, ')
          ..write('crashReportsOptOut: $crashReportsOptOut, ')
          ..write('courseCompleted: $courseCompleted, ')
          ..write('capstoneCompleted: $capstoneCompleted, ')
          ..write('contentPackVersionsJson: $contentPackVersionsJson, ')
          ..write('schemaNote: $schemaNote')
          ..write(')'))
        .toString();
  }
}

class $ContentOverridesTable extends ContentOverrides
    with TableInfo<$ContentOverridesTable, ContentOverride> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentOverridesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _packIdMeta = const VerificationMeta('packId');
  @override
  late final GeneratedColumn<String> packId = GeneratedColumn<String>(
    'pack_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installedAtMeta = const VerificationMeta(
    'installedAt',
  );
  @override
  late final GeneratedColumn<DateTime> installedAt = GeneratedColumn<DateTime>(
    'installed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    packId,
    version,
    sha256,
    localPath,
    installedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_overrides';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentOverride> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pack_id')) {
      context.handle(
        _packIdMeta,
        packId.isAcceptableOrUnknown(data['pack_id']!, _packIdMeta),
      );
    } else if (isInserting) {
      context.missing(_packIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('installed_at')) {
      context.handle(
        _installedAtMeta,
        installedAt.isAcceptableOrUnknown(
          data['installed_at']!,
          _installedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {packId};
  @override
  ContentOverride map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentOverride(
      packId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pack_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      installedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}installed_at'],
      )!,
    );
  }

  @override
  $ContentOverridesTable createAlias(String alias) {
    return $ContentOverridesTable(attachedDatabase, alias);
  }
}

class ContentOverride extends DataClass implements Insertable<ContentOverride> {
  final String packId;
  final String version;
  final String sha256;
  final String localPath;
  final DateTime installedAt;
  const ContentOverride({
    required this.packId,
    required this.version,
    required this.sha256,
    required this.localPath,
    required this.installedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pack_id'] = Variable<String>(packId);
    map['version'] = Variable<String>(version);
    map['sha256'] = Variable<String>(sha256);
    map['local_path'] = Variable<String>(localPath);
    map['installed_at'] = Variable<DateTime>(installedAt);
    return map;
  }

  ContentOverridesCompanion toCompanion(bool nullToAbsent) {
    return ContentOverridesCompanion(
      packId: Value(packId),
      version: Value(version),
      sha256: Value(sha256),
      localPath: Value(localPath),
      installedAt: Value(installedAt),
    );
  }

  factory ContentOverride.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentOverride(
      packId: serializer.fromJson<String>(json['packId']),
      version: serializer.fromJson<String>(json['version']),
      sha256: serializer.fromJson<String>(json['sha256']),
      localPath: serializer.fromJson<String>(json['localPath']),
      installedAt: serializer.fromJson<DateTime>(json['installedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'packId': serializer.toJson<String>(packId),
      'version': serializer.toJson<String>(version),
      'sha256': serializer.toJson<String>(sha256),
      'localPath': serializer.toJson<String>(localPath),
      'installedAt': serializer.toJson<DateTime>(installedAt),
    };
  }

  ContentOverride copyWith({
    String? packId,
    String? version,
    String? sha256,
    String? localPath,
    DateTime? installedAt,
  }) => ContentOverride(
    packId: packId ?? this.packId,
    version: version ?? this.version,
    sha256: sha256 ?? this.sha256,
    localPath: localPath ?? this.localPath,
    installedAt: installedAt ?? this.installedAt,
  );
  ContentOverride copyWithCompanion(ContentOverridesCompanion data) {
    return ContentOverride(
      packId: data.packId.present ? data.packId.value : this.packId,
      version: data.version.present ? data.version.value : this.version,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      installedAt: data.installedAt.present
          ? data.installedAt.value
          : this.installedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentOverride(')
          ..write('packId: $packId, ')
          ..write('version: $version, ')
          ..write('sha256: $sha256, ')
          ..write('localPath: $localPath, ')
          ..write('installedAt: $installedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(packId, version, sha256, localPath, installedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentOverride &&
          other.packId == this.packId &&
          other.version == this.version &&
          other.sha256 == this.sha256 &&
          other.localPath == this.localPath &&
          other.installedAt == this.installedAt);
}

class ContentOverridesCompanion extends UpdateCompanion<ContentOverride> {
  final Value<String> packId;
  final Value<String> version;
  final Value<String> sha256;
  final Value<String> localPath;
  final Value<DateTime> installedAt;
  final Value<int> rowid;
  const ContentOverridesCompanion({
    this.packId = const Value.absent(),
    this.version = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.localPath = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentOverridesCompanion.insert({
    required String packId,
    required String version,
    required String sha256,
    required String localPath,
    required DateTime installedAt,
    this.rowid = const Value.absent(),
  }) : packId = Value(packId),
       version = Value(version),
       sha256 = Value(sha256),
       localPath = Value(localPath),
       installedAt = Value(installedAt);
  static Insertable<ContentOverride> custom({
    Expression<String>? packId,
    Expression<String>? version,
    Expression<String>? sha256,
    Expression<String>? localPath,
    Expression<DateTime>? installedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (packId != null) 'pack_id': packId,
      if (version != null) 'version': version,
      if (sha256 != null) 'sha256': sha256,
      if (localPath != null) 'local_path': localPath,
      if (installedAt != null) 'installed_at': installedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentOverridesCompanion copyWith({
    Value<String>? packId,
    Value<String>? version,
    Value<String>? sha256,
    Value<String>? localPath,
    Value<DateTime>? installedAt,
    Value<int>? rowid,
  }) {
    return ContentOverridesCompanion(
      packId: packId ?? this.packId,
      version: version ?? this.version,
      sha256: sha256 ?? this.sha256,
      localPath: localPath ?? this.localPath,
      installedAt: installedAt ?? this.installedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (packId.present) {
      map['pack_id'] = Variable<String>(packId.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (installedAt.present) {
      map['installed_at'] = Variable<DateTime>(installedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentOverridesCompanion(')
          ..write('packId: $packId, ')
          ..write('version: $version, ')
          ..write('sha256: $sha256, ')
          ..write('localPath: $localPath, ')
          ..write('installedAt: $installedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstallInfoTable extends InstallInfo
    with TableInfo<$InstallInfoTable, InstallInfoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallInfoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _installIdMeta = const VerificationMeta(
    'installId',
  );
  @override
  late final GeneratedColumn<String> installId = GeneratedColumn<String>(
    'install_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installedAtMeta = const VerificationMeta(
    'installedAt',
  );
  @override
  late final GeneratedColumn<DateTime> installedAt = GeneratedColumn<DateTime>(
    'installed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionCountMeta = const VerificationMeta(
    'sessionCount',
  );
  @override
  late final GeneratedColumn<int> sessionCount = GeneratedColumn<int>(
    'session_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstSessionDoneMeta = const VerificationMeta(
    'firstSessionDone',
  );
  @override
  late final GeneratedColumn<bool> firstSessionDone = GeneratedColumn<bool>(
    'first_session_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("first_session_done" IN (0, 1))',
    ),
  );
  static const VerificationMeta _onboardingCompletedAtMeta =
      const VerificationMeta('onboardingCompletedAt');
  @override
  late final GeneratedColumn<DateTime> onboardingCompletedAt =
      GeneratedColumn<DateTime>(
        'onboarding_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastRetentionBucketSentMeta =
      const VerificationMeta('lastRetentionBucketSent');
  @override
  late final GeneratedColumn<String> lastRetentionBucketSent =
      GeneratedColumn<String>(
        'last_retention_bucket_sent',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    installId,
    installedAt,
    sessionCount,
    firstSessionDone,
    onboardingCompletedAt,
    lastRetentionBucketSent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'install_info';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstallInfoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('install_id')) {
      context.handle(
        _installIdMeta,
        installId.isAcceptableOrUnknown(data['install_id']!, _installIdMeta),
      );
    } else if (isInserting) {
      context.missing(_installIdMeta);
    }
    if (data.containsKey('installed_at')) {
      context.handle(
        _installedAtMeta,
        installedAt.isAcceptableOrUnknown(
          data['installed_at']!,
          _installedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installedAtMeta);
    }
    if (data.containsKey('session_count')) {
      context.handle(
        _sessionCountMeta,
        sessionCount.isAcceptableOrUnknown(
          data['session_count']!,
          _sessionCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionCountMeta);
    }
    if (data.containsKey('first_session_done')) {
      context.handle(
        _firstSessionDoneMeta,
        firstSessionDone.isAcceptableOrUnknown(
          data['first_session_done']!,
          _firstSessionDoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstSessionDoneMeta);
    }
    if (data.containsKey('onboarding_completed_at')) {
      context.handle(
        _onboardingCompletedAtMeta,
        onboardingCompletedAt.isAcceptableOrUnknown(
          data['onboarding_completed_at']!,
          _onboardingCompletedAtMeta,
        ),
      );
    }
    if (data.containsKey('last_retention_bucket_sent')) {
      context.handle(
        _lastRetentionBucketSentMeta,
        lastRetentionBucketSent.isAcceptableOrUnknown(
          data['last_retention_bucket_sent']!,
          _lastRetentionBucketSentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastRetentionBucketSentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstallInfoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstallInfoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      installId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}install_id'],
      )!,
      installedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}installed_at'],
      )!,
      sessionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_count'],
      )!,
      firstSessionDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}first_session_done'],
      )!,
      onboardingCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}onboarding_completed_at'],
      ),
      lastRetentionBucketSent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_retention_bucket_sent'],
      )!,
    );
  }

  @override
  $InstallInfoTable createAlias(String alias) {
    return $InstallInfoTable(attachedDatabase, alias);
  }
}

class InstallInfoData extends DataClass implements Insertable<InstallInfoData> {
  final int id;
  final String installId;
  final DateTime installedAt;
  final int sessionCount;
  final bool firstSessionDone;
  final DateTime? onboardingCompletedAt;
  final String lastRetentionBucketSent;
  const InstallInfoData({
    required this.id,
    required this.installId,
    required this.installedAt,
    required this.sessionCount,
    required this.firstSessionDone,
    this.onboardingCompletedAt,
    required this.lastRetentionBucketSent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['install_id'] = Variable<String>(installId);
    map['installed_at'] = Variable<DateTime>(installedAt);
    map['session_count'] = Variable<int>(sessionCount);
    map['first_session_done'] = Variable<bool>(firstSessionDone);
    if (!nullToAbsent || onboardingCompletedAt != null) {
      map['onboarding_completed_at'] = Variable<DateTime>(
        onboardingCompletedAt,
      );
    }
    map['last_retention_bucket_sent'] = Variable<String>(
      lastRetentionBucketSent,
    );
    return map;
  }

  InstallInfoCompanion toCompanion(bool nullToAbsent) {
    return InstallInfoCompanion(
      id: Value(id),
      installId: Value(installId),
      installedAt: Value(installedAt),
      sessionCount: Value(sessionCount),
      firstSessionDone: Value(firstSessionDone),
      onboardingCompletedAt: onboardingCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(onboardingCompletedAt),
      lastRetentionBucketSent: Value(lastRetentionBucketSent),
    );
  }

  factory InstallInfoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstallInfoData(
      id: serializer.fromJson<int>(json['id']),
      installId: serializer.fromJson<String>(json['installId']),
      installedAt: serializer.fromJson<DateTime>(json['installedAt']),
      sessionCount: serializer.fromJson<int>(json['sessionCount']),
      firstSessionDone: serializer.fromJson<bool>(json['firstSessionDone']),
      onboardingCompletedAt: serializer.fromJson<DateTime?>(
        json['onboardingCompletedAt'],
      ),
      lastRetentionBucketSent: serializer.fromJson<String>(
        json['lastRetentionBucketSent'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'installId': serializer.toJson<String>(installId),
      'installedAt': serializer.toJson<DateTime>(installedAt),
      'sessionCount': serializer.toJson<int>(sessionCount),
      'firstSessionDone': serializer.toJson<bool>(firstSessionDone),
      'onboardingCompletedAt': serializer.toJson<DateTime?>(
        onboardingCompletedAt,
      ),
      'lastRetentionBucketSent': serializer.toJson<String>(
        lastRetentionBucketSent,
      ),
    };
  }

  InstallInfoData copyWith({
    int? id,
    String? installId,
    DateTime? installedAt,
    int? sessionCount,
    bool? firstSessionDone,
    Value<DateTime?> onboardingCompletedAt = const Value.absent(),
    String? lastRetentionBucketSent,
  }) => InstallInfoData(
    id: id ?? this.id,
    installId: installId ?? this.installId,
    installedAt: installedAt ?? this.installedAt,
    sessionCount: sessionCount ?? this.sessionCount,
    firstSessionDone: firstSessionDone ?? this.firstSessionDone,
    onboardingCompletedAt: onboardingCompletedAt.present
        ? onboardingCompletedAt.value
        : this.onboardingCompletedAt,
    lastRetentionBucketSent:
        lastRetentionBucketSent ?? this.lastRetentionBucketSent,
  );
  InstallInfoData copyWithCompanion(InstallInfoCompanion data) {
    return InstallInfoData(
      id: data.id.present ? data.id.value : this.id,
      installId: data.installId.present ? data.installId.value : this.installId,
      installedAt: data.installedAt.present
          ? data.installedAt.value
          : this.installedAt,
      sessionCount: data.sessionCount.present
          ? data.sessionCount.value
          : this.sessionCount,
      firstSessionDone: data.firstSessionDone.present
          ? data.firstSessionDone.value
          : this.firstSessionDone,
      onboardingCompletedAt: data.onboardingCompletedAt.present
          ? data.onboardingCompletedAt.value
          : this.onboardingCompletedAt,
      lastRetentionBucketSent: data.lastRetentionBucketSent.present
          ? data.lastRetentionBucketSent.value
          : this.lastRetentionBucketSent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstallInfoData(')
          ..write('id: $id, ')
          ..write('installId: $installId, ')
          ..write('installedAt: $installedAt, ')
          ..write('sessionCount: $sessionCount, ')
          ..write('firstSessionDone: $firstSessionDone, ')
          ..write('onboardingCompletedAt: $onboardingCompletedAt, ')
          ..write('lastRetentionBucketSent: $lastRetentionBucketSent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    installId,
    installedAt,
    sessionCount,
    firstSessionDone,
    onboardingCompletedAt,
    lastRetentionBucketSent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstallInfoData &&
          other.id == this.id &&
          other.installId == this.installId &&
          other.installedAt == this.installedAt &&
          other.sessionCount == this.sessionCount &&
          other.firstSessionDone == this.firstSessionDone &&
          other.onboardingCompletedAt == this.onboardingCompletedAt &&
          other.lastRetentionBucketSent == this.lastRetentionBucketSent);
}

class InstallInfoCompanion extends UpdateCompanion<InstallInfoData> {
  final Value<int> id;
  final Value<String> installId;
  final Value<DateTime> installedAt;
  final Value<int> sessionCount;
  final Value<bool> firstSessionDone;
  final Value<DateTime?> onboardingCompletedAt;
  final Value<String> lastRetentionBucketSent;
  const InstallInfoCompanion({
    this.id = const Value.absent(),
    this.installId = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.sessionCount = const Value.absent(),
    this.firstSessionDone = const Value.absent(),
    this.onboardingCompletedAt = const Value.absent(),
    this.lastRetentionBucketSent = const Value.absent(),
  });
  InstallInfoCompanion.insert({
    this.id = const Value.absent(),
    required String installId,
    required DateTime installedAt,
    required int sessionCount,
    required bool firstSessionDone,
    this.onboardingCompletedAt = const Value.absent(),
    required String lastRetentionBucketSent,
  }) : installId = Value(installId),
       installedAt = Value(installedAt),
       sessionCount = Value(sessionCount),
       firstSessionDone = Value(firstSessionDone),
       lastRetentionBucketSent = Value(lastRetentionBucketSent);
  static Insertable<InstallInfoData> custom({
    Expression<int>? id,
    Expression<String>? installId,
    Expression<DateTime>? installedAt,
    Expression<int>? sessionCount,
    Expression<bool>? firstSessionDone,
    Expression<DateTime>? onboardingCompletedAt,
    Expression<String>? lastRetentionBucketSent,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (installId != null) 'install_id': installId,
      if (installedAt != null) 'installed_at': installedAt,
      if (sessionCount != null) 'session_count': sessionCount,
      if (firstSessionDone != null) 'first_session_done': firstSessionDone,
      if (onboardingCompletedAt != null)
        'onboarding_completed_at': onboardingCompletedAt,
      if (lastRetentionBucketSent != null)
        'last_retention_bucket_sent': lastRetentionBucketSent,
    });
  }

  InstallInfoCompanion copyWith({
    Value<int>? id,
    Value<String>? installId,
    Value<DateTime>? installedAt,
    Value<int>? sessionCount,
    Value<bool>? firstSessionDone,
    Value<DateTime?>? onboardingCompletedAt,
    Value<String>? lastRetentionBucketSent,
  }) {
    return InstallInfoCompanion(
      id: id ?? this.id,
      installId: installId ?? this.installId,
      installedAt: installedAt ?? this.installedAt,
      sessionCount: sessionCount ?? this.sessionCount,
      firstSessionDone: firstSessionDone ?? this.firstSessionDone,
      onboardingCompletedAt:
          onboardingCompletedAt ?? this.onboardingCompletedAt,
      lastRetentionBucketSent:
          lastRetentionBucketSent ?? this.lastRetentionBucketSent,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (installId.present) {
      map['install_id'] = Variable<String>(installId.value);
    }
    if (installedAt.present) {
      map['installed_at'] = Variable<DateTime>(installedAt.value);
    }
    if (sessionCount.present) {
      map['session_count'] = Variable<int>(sessionCount.value);
    }
    if (firstSessionDone.present) {
      map['first_session_done'] = Variable<bool>(firstSessionDone.value);
    }
    if (onboardingCompletedAt.present) {
      map['onboarding_completed_at'] = Variable<DateTime>(
        onboardingCompletedAt.value,
      );
    }
    if (lastRetentionBucketSent.present) {
      map['last_retention_bucket_sent'] = Variable<String>(
        lastRetentionBucketSent.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallInfoCompanion(')
          ..write('id: $id, ')
          ..write('installId: $installId, ')
          ..write('installedAt: $installedAt, ')
          ..write('sessionCount: $sessionCount, ')
          ..write('firstSessionDone: $firstSessionDone, ')
          ..write('onboardingCompletedAt: $onboardingCompletedAt, ')
          ..write('lastRetentionBucketSent: $lastRetentionBucketSent')
          ..write(')'))
        .toString();
  }
}

class $AnalyticsQueueTable extends AnalyticsQueue
    with TableInfo<$AnalyticsQueueTable, AnalyticsQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalyticsQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _eventNameMeta = const VerificationMeta(
    'eventName',
  );
  @override
  late final GeneratedColumn<String> eventName = GeneratedColumn<String>(
    'event_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propsJsonMeta = const VerificationMeta(
    'propsJson',
  );
  @override
  late final GeneratedColumn<String> propsJson = GeneratedColumn<String>(
    'props_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, eventName, propsJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analytics_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnalyticsQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('event_name')) {
      context.handle(
        _eventNameMeta,
        eventName.isAcceptableOrUnknown(data['event_name']!, _eventNameMeta),
      );
    } else if (isInserting) {
      context.missing(_eventNameMeta);
    }
    if (data.containsKey('props_json')) {
      context.handle(
        _propsJsonMeta,
        propsJson.isAcceptableOrUnknown(data['props_json']!, _propsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_propsJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnalyticsQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnalyticsQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      eventName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_name'],
      )!,
      propsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}props_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AnalyticsQueueTable createAlias(String alias) {
    return $AnalyticsQueueTable(attachedDatabase, alias);
  }
}

class AnalyticsQueueData extends DataClass
    implements Insertable<AnalyticsQueueData> {
  final int id;
  final String eventName;
  final String propsJson;
  final DateTime createdAt;
  const AnalyticsQueueData({
    required this.id,
    required this.eventName,
    required this.propsJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['event_name'] = Variable<String>(eventName);
    map['props_json'] = Variable<String>(propsJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AnalyticsQueueCompanion toCompanion(bool nullToAbsent) {
    return AnalyticsQueueCompanion(
      id: Value(id),
      eventName: Value(eventName),
      propsJson: Value(propsJson),
      createdAt: Value(createdAt),
    );
  }

  factory AnalyticsQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnalyticsQueueData(
      id: serializer.fromJson<int>(json['id']),
      eventName: serializer.fromJson<String>(json['eventName']),
      propsJson: serializer.fromJson<String>(json['propsJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'eventName': serializer.toJson<String>(eventName),
      'propsJson': serializer.toJson<String>(propsJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AnalyticsQueueData copyWith({
    int? id,
    String? eventName,
    String? propsJson,
    DateTime? createdAt,
  }) => AnalyticsQueueData(
    id: id ?? this.id,
    eventName: eventName ?? this.eventName,
    propsJson: propsJson ?? this.propsJson,
    createdAt: createdAt ?? this.createdAt,
  );
  AnalyticsQueueData copyWithCompanion(AnalyticsQueueCompanion data) {
    return AnalyticsQueueData(
      id: data.id.present ? data.id.value : this.id,
      eventName: data.eventName.present ? data.eventName.value : this.eventName,
      propsJson: data.propsJson.present ? data.propsJson.value : this.propsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnalyticsQueueData(')
          ..write('id: $id, ')
          ..write('eventName: $eventName, ')
          ..write('propsJson: $propsJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, eventName, propsJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalyticsQueueData &&
          other.id == this.id &&
          other.eventName == this.eventName &&
          other.propsJson == this.propsJson &&
          other.createdAt == this.createdAt);
}

class AnalyticsQueueCompanion extends UpdateCompanion<AnalyticsQueueData> {
  final Value<int> id;
  final Value<String> eventName;
  final Value<String> propsJson;
  final Value<DateTime> createdAt;
  const AnalyticsQueueCompanion({
    this.id = const Value.absent(),
    this.eventName = const Value.absent(),
    this.propsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AnalyticsQueueCompanion.insert({
    this.id = const Value.absent(),
    required String eventName,
    required String propsJson,
    required DateTime createdAt,
  }) : eventName = Value(eventName),
       propsJson = Value(propsJson),
       createdAt = Value(createdAt);
  static Insertable<AnalyticsQueueData> custom({
    Expression<int>? id,
    Expression<String>? eventName,
    Expression<String>? propsJson,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventName != null) 'event_name': eventName,
      if (propsJson != null) 'props_json': propsJson,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AnalyticsQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? eventName,
    Value<String>? propsJson,
    Value<DateTime>? createdAt,
  }) {
    return AnalyticsQueueCompanion(
      id: id ?? this.id,
      eventName: eventName ?? this.eventName,
      propsJson: propsJson ?? this.propsJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (eventName.present) {
      map['event_name'] = Variable<String>(eventName.value);
    }
    if (propsJson.present) {
      map['props_json'] = Variable<String>(propsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalyticsQueueCompanion(')
          ..write('id: $id, ')
          ..write('eventName: $eventName, ')
          ..write('propsJson: $propsJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AdFrequencyStateTable extends AdFrequencyState
    with TableInfo<$AdFrequencyStateTable, AdFrequencyStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdFrequencyStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayYmdMeta = const VerificationMeta('dayYmd');
  @override
  late final GeneratedColumn<String> dayYmd = GeneratedColumn<String>(
    'day_ymd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shownTodayMeta = const VerificationMeta(
    'shownToday',
  );
  @override
  late final GeneratedColumn<int> shownToday = GeneratedColumn<int>(
    'shown_today',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shownThisSessionMeta = const VerificationMeta(
    'shownThisSession',
  );
  @override
  late final GeneratedColumn<int> shownThisSession = GeneratedColumn<int>(
    'shown_this_session',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastShownAtMeta = const VerificationMeta(
    'lastShownAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastShownAt = GeneratedColumn<DateTime>(
    'last_shown_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rewardedTodayMeta = const VerificationMeta(
    'rewardedToday',
  );
  @override
  late final GeneratedColumn<int> rewardedToday = GeneratedColumn<int>(
    'rewarded_today',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayYmd,
    shownToday,
    shownThisSession,
    lastShownAt,
    rewardedToday,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ad_frequency_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdFrequencyStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day_ymd')) {
      context.handle(
        _dayYmdMeta,
        dayYmd.isAcceptableOrUnknown(data['day_ymd']!, _dayYmdMeta),
      );
    } else if (isInserting) {
      context.missing(_dayYmdMeta);
    }
    if (data.containsKey('shown_today')) {
      context.handle(
        _shownTodayMeta,
        shownToday.isAcceptableOrUnknown(data['shown_today']!, _shownTodayMeta),
      );
    } else if (isInserting) {
      context.missing(_shownTodayMeta);
    }
    if (data.containsKey('shown_this_session')) {
      context.handle(
        _shownThisSessionMeta,
        shownThisSession.isAcceptableOrUnknown(
          data['shown_this_session']!,
          _shownThisSessionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shownThisSessionMeta);
    }
    if (data.containsKey('last_shown_at')) {
      context.handle(
        _lastShownAtMeta,
        lastShownAt.isAcceptableOrUnknown(
          data['last_shown_at']!,
          _lastShownAtMeta,
        ),
      );
    }
    if (data.containsKey('rewarded_today')) {
      context.handle(
        _rewardedTodayMeta,
        rewardedToday.isAcceptableOrUnknown(
          data['rewarded_today']!,
          _rewardedTodayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rewardedTodayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdFrequencyStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdFrequencyStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dayYmd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_ymd'],
      )!,
      shownToday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shown_today'],
      )!,
      shownThisSession: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shown_this_session'],
      )!,
      lastShownAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_shown_at'],
      ),
      rewardedToday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rewarded_today'],
      )!,
    );
  }

  @override
  $AdFrequencyStateTable createAlias(String alias) {
    return $AdFrequencyStateTable(attachedDatabase, alias);
  }
}

class AdFrequencyStateData extends DataClass
    implements Insertable<AdFrequencyStateData> {
  final int id;
  final String dayYmd;
  final int shownToday;
  final int shownThisSession;
  final DateTime? lastShownAt;
  final int rewardedToday;
  const AdFrequencyStateData({
    required this.id,
    required this.dayYmd,
    required this.shownToday,
    required this.shownThisSession,
    this.lastShownAt,
    required this.rewardedToday,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day_ymd'] = Variable<String>(dayYmd);
    map['shown_today'] = Variable<int>(shownToday);
    map['shown_this_session'] = Variable<int>(shownThisSession);
    if (!nullToAbsent || lastShownAt != null) {
      map['last_shown_at'] = Variable<DateTime>(lastShownAt);
    }
    map['rewarded_today'] = Variable<int>(rewardedToday);
    return map;
  }

  AdFrequencyStateCompanion toCompanion(bool nullToAbsent) {
    return AdFrequencyStateCompanion(
      id: Value(id),
      dayYmd: Value(dayYmd),
      shownToday: Value(shownToday),
      shownThisSession: Value(shownThisSession),
      lastShownAt: lastShownAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastShownAt),
      rewardedToday: Value(rewardedToday),
    );
  }

  factory AdFrequencyStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdFrequencyStateData(
      id: serializer.fromJson<int>(json['id']),
      dayYmd: serializer.fromJson<String>(json['dayYmd']),
      shownToday: serializer.fromJson<int>(json['shownToday']),
      shownThisSession: serializer.fromJson<int>(json['shownThisSession']),
      lastShownAt: serializer.fromJson<DateTime?>(json['lastShownAt']),
      rewardedToday: serializer.fromJson<int>(json['rewardedToday']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dayYmd': serializer.toJson<String>(dayYmd),
      'shownToday': serializer.toJson<int>(shownToday),
      'shownThisSession': serializer.toJson<int>(shownThisSession),
      'lastShownAt': serializer.toJson<DateTime?>(lastShownAt),
      'rewardedToday': serializer.toJson<int>(rewardedToday),
    };
  }

  AdFrequencyStateData copyWith({
    int? id,
    String? dayYmd,
    int? shownToday,
    int? shownThisSession,
    Value<DateTime?> lastShownAt = const Value.absent(),
    int? rewardedToday,
  }) => AdFrequencyStateData(
    id: id ?? this.id,
    dayYmd: dayYmd ?? this.dayYmd,
    shownToday: shownToday ?? this.shownToday,
    shownThisSession: shownThisSession ?? this.shownThisSession,
    lastShownAt: lastShownAt.present ? lastShownAt.value : this.lastShownAt,
    rewardedToday: rewardedToday ?? this.rewardedToday,
  );
  AdFrequencyStateData copyWithCompanion(AdFrequencyStateCompanion data) {
    return AdFrequencyStateData(
      id: data.id.present ? data.id.value : this.id,
      dayYmd: data.dayYmd.present ? data.dayYmd.value : this.dayYmd,
      shownToday: data.shownToday.present
          ? data.shownToday.value
          : this.shownToday,
      shownThisSession: data.shownThisSession.present
          ? data.shownThisSession.value
          : this.shownThisSession,
      lastShownAt: data.lastShownAt.present
          ? data.lastShownAt.value
          : this.lastShownAt,
      rewardedToday: data.rewardedToday.present
          ? data.rewardedToday.value
          : this.rewardedToday,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdFrequencyStateData(')
          ..write('id: $id, ')
          ..write('dayYmd: $dayYmd, ')
          ..write('shownToday: $shownToday, ')
          ..write('shownThisSession: $shownThisSession, ')
          ..write('lastShownAt: $lastShownAt, ')
          ..write('rewardedToday: $rewardedToday')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dayYmd,
    shownToday,
    shownThisSession,
    lastShownAt,
    rewardedToday,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdFrequencyStateData &&
          other.id == this.id &&
          other.dayYmd == this.dayYmd &&
          other.shownToday == this.shownToday &&
          other.shownThisSession == this.shownThisSession &&
          other.lastShownAt == this.lastShownAt &&
          other.rewardedToday == this.rewardedToday);
}

class AdFrequencyStateCompanion extends UpdateCompanion<AdFrequencyStateData> {
  final Value<int> id;
  final Value<String> dayYmd;
  final Value<int> shownToday;
  final Value<int> shownThisSession;
  final Value<DateTime?> lastShownAt;
  final Value<int> rewardedToday;
  const AdFrequencyStateCompanion({
    this.id = const Value.absent(),
    this.dayYmd = const Value.absent(),
    this.shownToday = const Value.absent(),
    this.shownThisSession = const Value.absent(),
    this.lastShownAt = const Value.absent(),
    this.rewardedToday = const Value.absent(),
  });
  AdFrequencyStateCompanion.insert({
    this.id = const Value.absent(),
    required String dayYmd,
    required int shownToday,
    required int shownThisSession,
    this.lastShownAt = const Value.absent(),
    required int rewardedToday,
  }) : dayYmd = Value(dayYmd),
       shownToday = Value(shownToday),
       shownThisSession = Value(shownThisSession),
       rewardedToday = Value(rewardedToday);
  static Insertable<AdFrequencyStateData> custom({
    Expression<int>? id,
    Expression<String>? dayYmd,
    Expression<int>? shownToday,
    Expression<int>? shownThisSession,
    Expression<DateTime>? lastShownAt,
    Expression<int>? rewardedToday,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayYmd != null) 'day_ymd': dayYmd,
      if (shownToday != null) 'shown_today': shownToday,
      if (shownThisSession != null) 'shown_this_session': shownThisSession,
      if (lastShownAt != null) 'last_shown_at': lastShownAt,
      if (rewardedToday != null) 'rewarded_today': rewardedToday,
    });
  }

  AdFrequencyStateCompanion copyWith({
    Value<int>? id,
    Value<String>? dayYmd,
    Value<int>? shownToday,
    Value<int>? shownThisSession,
    Value<DateTime?>? lastShownAt,
    Value<int>? rewardedToday,
  }) {
    return AdFrequencyStateCompanion(
      id: id ?? this.id,
      dayYmd: dayYmd ?? this.dayYmd,
      shownToday: shownToday ?? this.shownToday,
      shownThisSession: shownThisSession ?? this.shownThisSession,
      lastShownAt: lastShownAt ?? this.lastShownAt,
      rewardedToday: rewardedToday ?? this.rewardedToday,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dayYmd.present) {
      map['day_ymd'] = Variable<String>(dayYmd.value);
    }
    if (shownToday.present) {
      map['shown_today'] = Variable<int>(shownToday.value);
    }
    if (shownThisSession.present) {
      map['shown_this_session'] = Variable<int>(shownThisSession.value);
    }
    if (lastShownAt.present) {
      map['last_shown_at'] = Variable<DateTime>(lastShownAt.value);
    }
    if (rewardedToday.present) {
      map['rewarded_today'] = Variable<int>(rewardedToday.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdFrequencyStateCompanion(')
          ..write('id: $id, ')
          ..write('dayYmd: $dayYmd, ')
          ..write('shownToday: $shownToday, ')
          ..write('shownThisSession: $shownThisSession, ')
          ..write('lastShownAt: $lastShownAt, ')
          ..write('rewardedToday: $rewardedToday')
          ..write(')'))
        .toString();
  }
}

class $ConsentStateTable extends ConsentState
    with TableInfo<$ConsentStateTable, ConsentStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsentStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attStatusMeta = const VerificationMeta(
    'attStatus',
  );
  @override
  late final GeneratedColumn<String> attStatus = GeneratedColumn<String>(
    'att_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _adConsentMeta = const VerificationMeta(
    'adConsent',
  );
  @override
  late final GeneratedColumn<String> adConsent = GeneratedColumn<String>(
    'ad_consent',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _adsPrivacyOptOutMeta = const VerificationMeta(
    'adsPrivacyOptOut',
  );
  @override
  late final GeneratedColumn<bool> adsPrivacyOptOut = GeneratedColumn<bool>(
    'ads_privacy_opt_out',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ads_privacy_opt_out" IN (0, 1))',
    ),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    attStatus,
    adConsent,
    adsPrivacyOptOut,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consent_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsentStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('att_status')) {
      context.handle(
        _attStatusMeta,
        attStatus.isAcceptableOrUnknown(data['att_status']!, _attStatusMeta),
      );
    } else if (isInserting) {
      context.missing(_attStatusMeta);
    }
    if (data.containsKey('ad_consent')) {
      context.handle(
        _adConsentMeta,
        adConsent.isAcceptableOrUnknown(data['ad_consent']!, _adConsentMeta),
      );
    } else if (isInserting) {
      context.missing(_adConsentMeta);
    }
    if (data.containsKey('ads_privacy_opt_out')) {
      context.handle(
        _adsPrivacyOptOutMeta,
        adsPrivacyOptOut.isAcceptableOrUnknown(
          data['ads_privacy_opt_out']!,
          _adsPrivacyOptOutMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_adsPrivacyOptOutMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsentStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsentStateData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      attStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}att_status'],
      )!,
      adConsent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ad_consent'],
      )!,
      adsPrivacyOptOut: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ads_privacy_opt_out'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ConsentStateTable createAlias(String alias) {
    return $ConsentStateTable(attachedDatabase, alias);
  }
}

class ConsentStateData extends DataClass
    implements Insertable<ConsentStateData> {
  final int id;
  final String attStatus;
  final String adConsent;
  final bool adsPrivacyOptOut;
  final DateTime updatedAt;
  const ConsentStateData({
    required this.id,
    required this.attStatus,
    required this.adConsent,
    required this.adsPrivacyOptOut,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['att_status'] = Variable<String>(attStatus);
    map['ad_consent'] = Variable<String>(adConsent);
    map['ads_privacy_opt_out'] = Variable<bool>(adsPrivacyOptOut);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ConsentStateCompanion toCompanion(bool nullToAbsent) {
    return ConsentStateCompanion(
      id: Value(id),
      attStatus: Value(attStatus),
      adConsent: Value(adConsent),
      adsPrivacyOptOut: Value(adsPrivacyOptOut),
      updatedAt: Value(updatedAt),
    );
  }

  factory ConsentStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsentStateData(
      id: serializer.fromJson<int>(json['id']),
      attStatus: serializer.fromJson<String>(json['attStatus']),
      adConsent: serializer.fromJson<String>(json['adConsent']),
      adsPrivacyOptOut: serializer.fromJson<bool>(json['adsPrivacyOptOut']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'attStatus': serializer.toJson<String>(attStatus),
      'adConsent': serializer.toJson<String>(adConsent),
      'adsPrivacyOptOut': serializer.toJson<bool>(adsPrivacyOptOut),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ConsentStateData copyWith({
    int? id,
    String? attStatus,
    String? adConsent,
    bool? adsPrivacyOptOut,
    DateTime? updatedAt,
  }) => ConsentStateData(
    id: id ?? this.id,
    attStatus: attStatus ?? this.attStatus,
    adConsent: adConsent ?? this.adConsent,
    adsPrivacyOptOut: adsPrivacyOptOut ?? this.adsPrivacyOptOut,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ConsentStateData copyWithCompanion(ConsentStateCompanion data) {
    return ConsentStateData(
      id: data.id.present ? data.id.value : this.id,
      attStatus: data.attStatus.present ? data.attStatus.value : this.attStatus,
      adConsent: data.adConsent.present ? data.adConsent.value : this.adConsent,
      adsPrivacyOptOut: data.adsPrivacyOptOut.present
          ? data.adsPrivacyOptOut.value
          : this.adsPrivacyOptOut,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsentStateData(')
          ..write('id: $id, ')
          ..write('attStatus: $attStatus, ')
          ..write('adConsent: $adConsent, ')
          ..write('adsPrivacyOptOut: $adsPrivacyOptOut, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, attStatus, adConsent, adsPrivacyOptOut, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsentStateData &&
          other.id == this.id &&
          other.attStatus == this.attStatus &&
          other.adConsent == this.adConsent &&
          other.adsPrivacyOptOut == this.adsPrivacyOptOut &&
          other.updatedAt == this.updatedAt);
}

class ConsentStateCompanion extends UpdateCompanion<ConsentStateData> {
  final Value<int> id;
  final Value<String> attStatus;
  final Value<String> adConsent;
  final Value<bool> adsPrivacyOptOut;
  final Value<DateTime> updatedAt;
  const ConsentStateCompanion({
    this.id = const Value.absent(),
    this.attStatus = const Value.absent(),
    this.adConsent = const Value.absent(),
    this.adsPrivacyOptOut = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ConsentStateCompanion.insert({
    this.id = const Value.absent(),
    required String attStatus,
    required String adConsent,
    required bool adsPrivacyOptOut,
    required DateTime updatedAt,
  }) : attStatus = Value(attStatus),
       adConsent = Value(adConsent),
       adsPrivacyOptOut = Value(adsPrivacyOptOut),
       updatedAt = Value(updatedAt);
  static Insertable<ConsentStateData> custom({
    Expression<int>? id,
    Expression<String>? attStatus,
    Expression<String>? adConsent,
    Expression<bool>? adsPrivacyOptOut,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (attStatus != null) 'att_status': attStatus,
      if (adConsent != null) 'ad_consent': adConsent,
      if (adsPrivacyOptOut != null) 'ads_privacy_opt_out': adsPrivacyOptOut,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ConsentStateCompanion copyWith({
    Value<int>? id,
    Value<String>? attStatus,
    Value<String>? adConsent,
    Value<bool>? adsPrivacyOptOut,
    Value<DateTime>? updatedAt,
  }) {
    return ConsentStateCompanion(
      id: id ?? this.id,
      attStatus: attStatus ?? this.attStatus,
      adConsent: adConsent ?? this.adConsent,
      adsPrivacyOptOut: adsPrivacyOptOut ?? this.adsPrivacyOptOut,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (attStatus.present) {
      map['att_status'] = Variable<String>(attStatus.value);
    }
    if (adConsent.present) {
      map['ad_consent'] = Variable<String>(adConsent.value);
    }
    if (adsPrivacyOptOut.present) {
      map['ads_privacy_opt_out'] = Variable<bool>(adsPrivacyOptOut.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsentStateCompanion(')
          ..write('id: $id, ')
          ..write('attStatus: $attStatus, ')
          ..write('adConsent: $adConsent, ')
          ..write('adsPrivacyOptOut: $adsPrivacyOptOut, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ModuleProgressTable moduleProgress = $ModuleProgressTable(this);
  late final $LessonProgressTable lessonProgress = $LessonProgressTable(this);
  late final $DrillAttemptsTable drillAttempts = $DrillAttemptsTable(this);
  late final $SrsReviewQueueTable srsReviewQueue = $SrsReviewQueueTable(this);
  late final $DailyStreakLogTable dailyStreakLog = $DailyStreakLogTable(this);
  late final $StreakStateTable streakState = $StreakStateTable(this);
  late final $DailyChallengeTable dailyChallenge = $DailyChallengeTable(this);
  late final $ReplaySessionsTable replaySessions = $ReplaySessionsTable(this);
  late final $ReplayInProgressTable replayInProgress = $ReplayInProgressTable(
    this,
  );
  late final $ActiveSessionTable activeSession = $ActiveSessionTable(this);
  late final $PlacementResultsTable placementResults = $PlacementResultsTable(
    this,
  );
  late final $UserPrefsTable userPrefs = $UserPrefsTable(this);
  late final $ContentOverridesTable contentOverrides = $ContentOverridesTable(
    this,
  );
  late final $InstallInfoTable installInfo = $InstallInfoTable(this);
  late final $AnalyticsQueueTable analyticsQueue = $AnalyticsQueueTable(this);
  late final $AdFrequencyStateTable adFrequencyState = $AdFrequencyStateTable(
    this,
  );
  late final $ConsentStateTable consentState = $ConsentStateTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    moduleProgress,
    lessonProgress,
    drillAttempts,
    srsReviewQueue,
    dailyStreakLog,
    streakState,
    dailyChallenge,
    replaySessions,
    replayInProgress,
    activeSession,
    placementResults,
    userPrefs,
    contentOverrides,
    installInfo,
    analyticsQueue,
    adFrequencyState,
    consentState,
  ];
}

typedef $$ModuleProgressTableCreateCompanionBuilder =
    ModuleProgressCompanion Function({
      required String moduleId,
      required String status,
      required int lessonsCompleted,
      Value<int?> bestMasteryScorePct,
      required int masteryAttempts,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$ModuleProgressTableUpdateCompanionBuilder =
    ModuleProgressCompanion Function({
      Value<String> moduleId,
      Value<String> status,
      Value<int> lessonsCompleted,
      Value<int?> bestMasteryScorePct,
      Value<int> masteryAttempts,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

class $$ModuleProgressTableFilterComposer
    extends Composer<_$AppDatabase, $ModuleProgressTable> {
  $$ModuleProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lessonsCompleted => $composableBuilder(
    column: $table.lessonsCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestMasteryScorePct => $composableBuilder(
    column: $table.bestMasteryScorePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get masteryAttempts => $composableBuilder(
    column: $table.masteryAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModuleProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $ModuleProgressTable> {
  $$ModuleProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lessonsCompleted => $composableBuilder(
    column: $table.lessonsCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestMasteryScorePct => $composableBuilder(
    column: $table.bestMasteryScorePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get masteryAttempts => $composableBuilder(
    column: $table.masteryAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModuleProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModuleProgressTable> {
  $$ModuleProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get lessonsCompleted => $composableBuilder(
    column: $table.lessonsCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bestMasteryScorePct => $composableBuilder(
    column: $table.bestMasteryScorePct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get masteryAttempts => $composableBuilder(
    column: $table.masteryAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$ModuleProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModuleProgressTable,
          ModuleProgressData,
          $$ModuleProgressTableFilterComposer,
          $$ModuleProgressTableOrderingComposer,
          $$ModuleProgressTableAnnotationComposer,
          $$ModuleProgressTableCreateCompanionBuilder,
          $$ModuleProgressTableUpdateCompanionBuilder,
          (
            ModuleProgressData,
            BaseReferences<
              _$AppDatabase,
              $ModuleProgressTable,
              ModuleProgressData
            >,
          ),
          ModuleProgressData,
          PrefetchHooks Function()
        > {
  $$ModuleProgressTableTableManager(
    _$AppDatabase db,
    $ModuleProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModuleProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModuleProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModuleProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> moduleId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> lessonsCompleted = const Value.absent(),
                Value<int?> bestMasteryScorePct = const Value.absent(),
                Value<int> masteryAttempts = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModuleProgressCompanion(
                moduleId: moduleId,
                status: status,
                lessonsCompleted: lessonsCompleted,
                bestMasteryScorePct: bestMasteryScorePct,
                masteryAttempts: masteryAttempts,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String moduleId,
                required String status,
                required int lessonsCompleted,
                Value<int?> bestMasteryScorePct = const Value.absent(),
                required int masteryAttempts,
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModuleProgressCompanion.insert(
                moduleId: moduleId,
                status: status,
                lessonsCompleted: lessonsCompleted,
                bestMasteryScorePct: bestMasteryScorePct,
                masteryAttempts: masteryAttempts,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModuleProgressTable, ModuleProgressData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ModuleProgressTable,
                    ModuleProgressData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModuleProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModuleProgressTable,
      ModuleProgressData,
      $$ModuleProgressTableFilterComposer,
      $$ModuleProgressTableOrderingComposer,
      $$ModuleProgressTableAnnotationComposer,
      $$ModuleProgressTableCreateCompanionBuilder,
      $$ModuleProgressTableUpdateCompanionBuilder,
      (
        ModuleProgressData,
        BaseReferences<_$AppDatabase, $ModuleProgressTable, ModuleProgressData>,
      ),
      ModuleProgressData,
      PrefetchHooks Function()
    >;
typedef $$LessonProgressTableCreateCompanionBuilder =
    LessonProgressCompanion Function({
      required String lessonId,
      required String moduleId,
      required bool completed,
      required int bestScorePct,
      required int lastStepIndex,
      Value<DateTime?> lastOpenedAt,
      Value<int> rowid,
    });
typedef $$LessonProgressTableUpdateCompanionBuilder =
    LessonProgressCompanion Function({
      Value<String> lessonId,
      Value<String> moduleId,
      Value<bool> completed,
      Value<int> bestScorePct,
      Value<int> lastStepIndex,
      Value<DateTime?> lastOpenedAt,
      Value<int> rowid,
    });

class $$LessonProgressTableFilterComposer
    extends Composer<_$AppDatabase, $LessonProgressTable> {
  $$LessonProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestScorePct => $composableBuilder(
    column: $table.bestScorePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastStepIndex => $composableBuilder(
    column: $table.lastStepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LessonProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonProgressTable> {
  $$LessonProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get lessonId => $composableBuilder(
    column: $table.lessonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestScorePct => $composableBuilder(
    column: $table.bestScorePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastStepIndex => $composableBuilder(
    column: $table.lastStepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LessonProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonProgressTable> {
  $$LessonProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get lessonId =>
      $composableBuilder(column: $table.lessonId, builder: (column) => column);

  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<int> get bestScorePct => $composableBuilder(
    column: $table.bestScorePct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastStepIndex => $composableBuilder(
    column: $table.lastStepIndex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastOpenedAt => $composableBuilder(
    column: $table.lastOpenedAt,
    builder: (column) => column,
  );
}

class $$LessonProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LessonProgressTable,
          LessonProgressData,
          $$LessonProgressTableFilterComposer,
          $$LessonProgressTableOrderingComposer,
          $$LessonProgressTableAnnotationComposer,
          $$LessonProgressTableCreateCompanionBuilder,
          $$LessonProgressTableUpdateCompanionBuilder,
          (
            LessonProgressData,
            BaseReferences<
              _$AppDatabase,
              $LessonProgressTable,
              LessonProgressData
            >,
          ),
          LessonProgressData,
          PrefetchHooks Function()
        > {
  $$LessonProgressTableTableManager(
    _$AppDatabase db,
    $LessonProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> lessonId = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> bestScorePct = const Value.absent(),
                Value<int> lastStepIndex = const Value.absent(),
                Value<DateTime?> lastOpenedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonProgressCompanion(
                lessonId: lessonId,
                moduleId: moduleId,
                completed: completed,
                bestScorePct: bestScorePct,
                lastStepIndex: lastStepIndex,
                lastOpenedAt: lastOpenedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String lessonId,
                required String moduleId,
                required bool completed,
                required int bestScorePct,
                required int lastStepIndex,
                Value<DateTime?> lastOpenedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonProgressCompanion.insert(
                lessonId: lessonId,
                moduleId: moduleId,
                completed: completed,
                bestScorePct: bestScorePct,
                lastStepIndex: lastStepIndex,
                lastOpenedAt: lastOpenedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LessonProgressTable, LessonProgressData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LessonProgressTable,
                    LessonProgressData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LessonProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LessonProgressTable,
      LessonProgressData,
      $$LessonProgressTableFilterComposer,
      $$LessonProgressTableOrderingComposer,
      $$LessonProgressTableAnnotationComposer,
      $$LessonProgressTableCreateCompanionBuilder,
      $$LessonProgressTableUpdateCompanionBuilder,
      (
        LessonProgressData,
        BaseReferences<_$AppDatabase, $LessonProgressTable, LessonProgressData>,
      ),
      LessonProgressData,
      PrefetchHooks Function()
    >;
typedef $$DrillAttemptsTableCreateCompanionBuilder =
    DrillAttemptsCompanion Function({
      Value<int> id,
      required String drillId,
      required String drillType,
      required String moduleId,
      required String source,
      required bool passed,
      required int scorePct,
      required int durationMs,
      required DateTime attemptedAt,
    });
typedef $$DrillAttemptsTableUpdateCompanionBuilder =
    DrillAttemptsCompanion Function({
      Value<int> id,
      Value<String> drillId,
      Value<String> drillType,
      Value<String> moduleId,
      Value<String> source,
      Value<bool> passed,
      Value<int> scorePct,
      Value<int> durationMs,
      Value<DateTime> attemptedAt,
    });

class $$DrillAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $DrillAttemptsTable> {
  $$DrillAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillType => $composableBuilder(
    column: $table.drillType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scorePct => $composableBuilder(
    column: $table.scorePct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DrillAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $DrillAttemptsTable> {
  $$DrillAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillType => $composableBuilder(
    column: $table.drillType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get passed => $composableBuilder(
    column: $table.passed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scorePct => $composableBuilder(
    column: $table.scorePct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DrillAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DrillAttemptsTable> {
  $$DrillAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get drillId =>
      $composableBuilder(column: $table.drillId, builder: (column) => column);

  GeneratedColumn<String> get drillType =>
      $composableBuilder(column: $table.drillType, builder: (column) => column);

  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get passed =>
      $composableBuilder(column: $table.passed, builder: (column) => column);

  GeneratedColumn<int> get scorePct =>
      $composableBuilder(column: $table.scorePct, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get attemptedAt => $composableBuilder(
    column: $table.attemptedAt,
    builder: (column) => column,
  );
}

class $$DrillAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DrillAttemptsTable,
          DrillAttempt,
          $$DrillAttemptsTableFilterComposer,
          $$DrillAttemptsTableOrderingComposer,
          $$DrillAttemptsTableAnnotationComposer,
          $$DrillAttemptsTableCreateCompanionBuilder,
          $$DrillAttemptsTableUpdateCompanionBuilder,
          (
            DrillAttempt,
            BaseReferences<_$AppDatabase, $DrillAttemptsTable, DrillAttempt>,
          ),
          DrillAttempt,
          PrefetchHooks Function()
        > {
  $$DrillAttemptsTableTableManager(_$AppDatabase db, $DrillAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DrillAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DrillAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DrillAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> drillId = const Value.absent(),
                Value<String> drillType = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> passed = const Value.absent(),
                Value<int> scorePct = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<DateTime> attemptedAt = const Value.absent(),
              }) => DrillAttemptsCompanion(
                id: id,
                drillId: drillId,
                drillType: drillType,
                moduleId: moduleId,
                source: source,
                passed: passed,
                scorePct: scorePct,
                durationMs: durationMs,
                attemptedAt: attemptedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String drillId,
                required String drillType,
                required String moduleId,
                required String source,
                required bool passed,
                required int scorePct,
                required int durationMs,
                required DateTime attemptedAt,
              }) => DrillAttemptsCompanion.insert(
                id: id,
                drillId: drillId,
                drillType: drillType,
                moduleId: moduleId,
                source: source,
                passed: passed,
                scorePct: scorePct,
                durationMs: durationMs,
                attemptedAt: attemptedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DrillAttemptsTable, DrillAttempt>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DrillAttemptsTable,
                    DrillAttempt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DrillAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DrillAttemptsTable,
      DrillAttempt,
      $$DrillAttemptsTableFilterComposer,
      $$DrillAttemptsTableOrderingComposer,
      $$DrillAttemptsTableAnnotationComposer,
      $$DrillAttemptsTableCreateCompanionBuilder,
      $$DrillAttemptsTableUpdateCompanionBuilder,
      (
        DrillAttempt,
        BaseReferences<_$AppDatabase, $DrillAttemptsTable, DrillAttempt>,
      ),
      DrillAttempt,
      PrefetchHooks Function()
    >;
typedef $$SrsReviewQueueTableCreateCompanionBuilder =
    SrsReviewQueueCompanion Function({
      required String drillId,
      required String moduleId,
      required int step,
      required int repetitions,
      required DateTime nextDueAt,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$SrsReviewQueueTableUpdateCompanionBuilder =
    SrsReviewQueueCompanion Function({
      Value<String> drillId,
      Value<String> moduleId,
      Value<int> step,
      Value<int> repetitions,
      Value<DateTime> nextDueAt,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

class $$SrsReviewQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SrsReviewQueueTable> {
  $$SrsReviewQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SrsReviewQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsReviewQueueTable> {
  $$SrsReviewQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SrsReviewQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsReviewQueueTable> {
  $$SrsReviewQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get drillId =>
      $composableBuilder(column: $table.drillId, builder: (column) => column);

  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<int> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$SrsReviewQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SrsReviewQueueTable,
          SrsReviewQueueData,
          $$SrsReviewQueueTableFilterComposer,
          $$SrsReviewQueueTableOrderingComposer,
          $$SrsReviewQueueTableAnnotationComposer,
          $$SrsReviewQueueTableCreateCompanionBuilder,
          $$SrsReviewQueueTableUpdateCompanionBuilder,
          (
            SrsReviewQueueData,
            BaseReferences<
              _$AppDatabase,
              $SrsReviewQueueTable,
              SrsReviewQueueData
            >,
          ),
          SrsReviewQueueData,
          PrefetchHooks Function()
        > {
  $$SrsReviewQueueTableTableManager(
    _$AppDatabase db,
    $SrsReviewQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsReviewQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsReviewQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsReviewQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> drillId = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<int> step = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
                Value<DateTime> nextDueAt = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SrsReviewQueueCompanion(
                drillId: drillId,
                moduleId: moduleId,
                step: step,
                repetitions: repetitions,
                nextDueAt: nextDueAt,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String drillId,
                required String moduleId,
                required int step,
                required int repetitions,
                required DateTime nextDueAt,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => SrsReviewQueueCompanion.insert(
                drillId: drillId,
                moduleId: moduleId,
                step: step,
                repetitions: repetitions,
                nextDueAt: nextDueAt,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SrsReviewQueueTable, SrsReviewQueueData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SrsReviewQueueTable,
                    SrsReviewQueueData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SrsReviewQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SrsReviewQueueTable,
      SrsReviewQueueData,
      $$SrsReviewQueueTableFilterComposer,
      $$SrsReviewQueueTableOrderingComposer,
      $$SrsReviewQueueTableAnnotationComposer,
      $$SrsReviewQueueTableCreateCompanionBuilder,
      $$SrsReviewQueueTableUpdateCompanionBuilder,
      (
        SrsReviewQueueData,
        BaseReferences<_$AppDatabase, $SrsReviewQueueTable, SrsReviewQueueData>,
      ),
      SrsReviewQueueData,
      PrefetchHooks Function()
    >;
typedef $$DailyStreakLogTableCreateCompanionBuilder =
    DailyStreakLogCompanion Function({
      required String localDateYmd,
      required bool lessonCompleted,
      required bool challengeCompleted,
      required int drillsCompleted,
      required bool freezeUsed,
      Value<int> rowid,
    });
typedef $$DailyStreakLogTableUpdateCompanionBuilder =
    DailyStreakLogCompanion Function({
      Value<String> localDateYmd,
      Value<bool> lessonCompleted,
      Value<bool> challengeCompleted,
      Value<int> drillsCompleted,
      Value<bool> freezeUsed,
      Value<int> rowid,
    });

class $$DailyStreakLogTableFilterComposer
    extends Composer<_$AppDatabase, $DailyStreakLogTable> {
  $$DailyStreakLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lessonCompleted => $composableBuilder(
    column: $table.lessonCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get challengeCompleted => $composableBuilder(
    column: $table.challengeCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get drillsCompleted => $composableBuilder(
    column: $table.drillsCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get freezeUsed => $composableBuilder(
    column: $table.freezeUsed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyStreakLogTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyStreakLogTable> {
  $$DailyStreakLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lessonCompleted => $composableBuilder(
    column: $table.lessonCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get challengeCompleted => $composableBuilder(
    column: $table.challengeCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get drillsCompleted => $composableBuilder(
    column: $table.drillsCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get freezeUsed => $composableBuilder(
    column: $table.freezeUsed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyStreakLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyStreakLogTable> {
  $$DailyStreakLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get lessonCompleted => $composableBuilder(
    column: $table.lessonCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get challengeCompleted => $composableBuilder(
    column: $table.challengeCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get drillsCompleted => $composableBuilder(
    column: $table.drillsCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get freezeUsed => $composableBuilder(
    column: $table.freezeUsed,
    builder: (column) => column,
  );
}

class $$DailyStreakLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyStreakLogTable,
          DailyStreakLogData,
          $$DailyStreakLogTableFilterComposer,
          $$DailyStreakLogTableOrderingComposer,
          $$DailyStreakLogTableAnnotationComposer,
          $$DailyStreakLogTableCreateCompanionBuilder,
          $$DailyStreakLogTableUpdateCompanionBuilder,
          (
            DailyStreakLogData,
            BaseReferences<
              _$AppDatabase,
              $DailyStreakLogTable,
              DailyStreakLogData
            >,
          ),
          DailyStreakLogData,
          PrefetchHooks Function()
        > {
  $$DailyStreakLogTableTableManager(
    _$AppDatabase db,
    $DailyStreakLogTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyStreakLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyStreakLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyStreakLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localDateYmd = const Value.absent(),
                Value<bool> lessonCompleted = const Value.absent(),
                Value<bool> challengeCompleted = const Value.absent(),
                Value<int> drillsCompleted = const Value.absent(),
                Value<bool> freezeUsed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyStreakLogCompanion(
                localDateYmd: localDateYmd,
                lessonCompleted: lessonCompleted,
                challengeCompleted: challengeCompleted,
                drillsCompleted: drillsCompleted,
                freezeUsed: freezeUsed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localDateYmd,
                required bool lessonCompleted,
                required bool challengeCompleted,
                required int drillsCompleted,
                required bool freezeUsed,
                Value<int> rowid = const Value.absent(),
              }) => DailyStreakLogCompanion.insert(
                localDateYmd: localDateYmd,
                lessonCompleted: lessonCompleted,
                challengeCompleted: challengeCompleted,
                drillsCompleted: drillsCompleted,
                freezeUsed: freezeUsed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyStreakLogTable, DailyStreakLogData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DailyStreakLogTable,
                    DailyStreakLogData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyStreakLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyStreakLogTable,
      DailyStreakLogData,
      $$DailyStreakLogTableFilterComposer,
      $$DailyStreakLogTableOrderingComposer,
      $$DailyStreakLogTableAnnotationComposer,
      $$DailyStreakLogTableCreateCompanionBuilder,
      $$DailyStreakLogTableUpdateCompanionBuilder,
      (
        DailyStreakLogData,
        BaseReferences<_$AppDatabase, $DailyStreakLogTable, DailyStreakLogData>,
      ),
      DailyStreakLogData,
      PrefetchHooks Function()
    >;
typedef $$StreakStateTableCreateCompanionBuilder =
    StreakStateCompanion Function({
      Value<int> id,
      required int current,
      required int longest,
      required int freezesStored,
      Value<String?> lastActiveYmd,
    });
typedef $$StreakStateTableUpdateCompanionBuilder =
    StreakStateCompanion Function({
      Value<int> id,
      Value<int> current,
      Value<int> longest,
      Value<int> freezesStored,
      Value<String?> lastActiveYmd,
    });

class $$StreakStateTableFilterComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get current => $composableBuilder(
    column: $table.current,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get longest => $composableBuilder(
    column: $table.longest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freezesStored => $composableBuilder(
    column: $table.freezesStored,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastActiveYmd => $composableBuilder(
    column: $table.lastActiveYmd,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakStateTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get current => $composableBuilder(
    column: $table.current,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get longest => $composableBuilder(
    column: $table.longest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freezesStored => $composableBuilder(
    column: $table.freezesStored,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastActiveYmd => $composableBuilder(
    column: $table.lastActiveYmd,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakStateTable> {
  $$StreakStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get current =>
      $composableBuilder(column: $table.current, builder: (column) => column);

  GeneratedColumn<int> get longest =>
      $composableBuilder(column: $table.longest, builder: (column) => column);

  GeneratedColumn<int> get freezesStored => $composableBuilder(
    column: $table.freezesStored,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastActiveYmd => $composableBuilder(
    column: $table.lastActiveYmd,
    builder: (column) => column,
  );
}

class $$StreakStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakStateTable,
          StreakStateData,
          $$StreakStateTableFilterComposer,
          $$StreakStateTableOrderingComposer,
          $$StreakStateTableAnnotationComposer,
          $$StreakStateTableCreateCompanionBuilder,
          $$StreakStateTableUpdateCompanionBuilder,
          (
            StreakStateData,
            BaseReferences<_$AppDatabase, $StreakStateTable, StreakStateData>,
          ),
          StreakStateData,
          PrefetchHooks Function()
        > {
  $$StreakStateTableTableManager(_$AppDatabase db, $StreakStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> current = const Value.absent(),
                Value<int> longest = const Value.absent(),
                Value<int> freezesStored = const Value.absent(),
                Value<String?> lastActiveYmd = const Value.absent(),
              }) => StreakStateCompanion(
                id: id,
                current: current,
                longest: longest,
                freezesStored: freezesStored,
                lastActiveYmd: lastActiveYmd,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int current,
                required int longest,
                required int freezesStored,
                Value<String?> lastActiveYmd = const Value.absent(),
              }) => StreakStateCompanion.insert(
                id: id,
                current: current,
                longest: longest,
                freezesStored: freezesStored,
                lastActiveYmd: lastActiveYmd,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StreakStateTable, StreakStateData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StreakStateTable,
                    StreakStateData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakStateTable,
      StreakStateData,
      $$StreakStateTableFilterComposer,
      $$StreakStateTableOrderingComposer,
      $$StreakStateTableAnnotationComposer,
      $$StreakStateTableCreateCompanionBuilder,
      $$StreakStateTableUpdateCompanionBuilder,
      (
        StreakStateData,
        BaseReferences<_$AppDatabase, $StreakStateTable, StreakStateData>,
      ),
      StreakStateData,
      PrefetchHooks Function()
    >;
typedef $$DailyChallengeTableCreateCompanionBuilder =
    DailyChallengeCompanion Function({
      required String localDateYmd,
      required int seed,
      required String drillIdsJson,
      required String resultsJson,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$DailyChallengeTableUpdateCompanionBuilder =
    DailyChallengeCompanion Function({
      Value<String> localDateYmd,
      Value<int> seed,
      Value<String> drillIdsJson,
      Value<String> resultsJson,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

class $$DailyChallengeTableFilterComposer
    extends Composer<_$AppDatabase, $DailyChallengeTable> {
  $$DailyChallengeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillIdsJson => $composableBuilder(
    column: $table.drillIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultsJson => $composableBuilder(
    column: $table.resultsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyChallengeTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyChallengeTable> {
  $$DailyChallengeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillIdsJson => $composableBuilder(
    column: $table.drillIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultsJson => $composableBuilder(
    column: $table.resultsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyChallengeTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyChallengeTable> {
  $$DailyChallengeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localDateYmd => $composableBuilder(
    column: $table.localDateYmd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seed =>
      $composableBuilder(column: $table.seed, builder: (column) => column);

  GeneratedColumn<String> get drillIdsJson => $composableBuilder(
    column: $table.drillIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resultsJson => $composableBuilder(
    column: $table.resultsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$DailyChallengeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyChallengeTable,
          DailyChallengeData,
          $$DailyChallengeTableFilterComposer,
          $$DailyChallengeTableOrderingComposer,
          $$DailyChallengeTableAnnotationComposer,
          $$DailyChallengeTableCreateCompanionBuilder,
          $$DailyChallengeTableUpdateCompanionBuilder,
          (
            DailyChallengeData,
            BaseReferences<
              _$AppDatabase,
              $DailyChallengeTable,
              DailyChallengeData
            >,
          ),
          DailyChallengeData,
          PrefetchHooks Function()
        > {
  $$DailyChallengeTableTableManager(
    _$AppDatabase db,
    $DailyChallengeTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyChallengeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyChallengeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyChallengeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localDateYmd = const Value.absent(),
                Value<int> seed = const Value.absent(),
                Value<String> drillIdsJson = const Value.absent(),
                Value<String> resultsJson = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyChallengeCompanion(
                localDateYmd: localDateYmd,
                seed: seed,
                drillIdsJson: drillIdsJson,
                resultsJson: resultsJson,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localDateYmd,
                required int seed,
                required String drillIdsJson,
                required String resultsJson,
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyChallengeCompanion.insert(
                localDateYmd: localDateYmd,
                seed: seed,
                drillIdsJson: drillIdsJson,
                resultsJson: resultsJson,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyChallengeTable, DailyChallengeData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DailyChallengeTable,
                    DailyChallengeData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyChallengeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyChallengeTable,
      DailyChallengeData,
      $$DailyChallengeTableFilterComposer,
      $$DailyChallengeTableOrderingComposer,
      $$DailyChallengeTableAnnotationComposer,
      $$DailyChallengeTableCreateCompanionBuilder,
      $$DailyChallengeTableUpdateCompanionBuilder,
      (
        DailyChallengeData,
        BaseReferences<_$AppDatabase, $DailyChallengeTable, DailyChallengeData>,
      ),
      DailyChallengeData,
      PrefetchHooks Function()
    >;
typedef $$ReplaySessionsTableCreateCompanionBuilder =
    ReplaySessionsCompanion Function({
      Value<int> id,
      required int seed,
      required int startingCapital,
      required int endingCapital,
      required double maxDrawdownPct,
      required int riskRuleViolations,
      required String tradesJson,
      required DateTime playedAt,
    });
typedef $$ReplaySessionsTableUpdateCompanionBuilder =
    ReplaySessionsCompanion Function({
      Value<int> id,
      Value<int> seed,
      Value<int> startingCapital,
      Value<int> endingCapital,
      Value<double> maxDrawdownPct,
      Value<int> riskRuleViolations,
      Value<String> tradesJson,
      Value<DateTime> playedAt,
    });

class $$ReplaySessionsTableFilterComposer
    extends Composer<_$AppDatabase, $ReplaySessionsTable> {
  $$ReplaySessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startingCapital => $composableBuilder(
    column: $table.startingCapital,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endingCapital => $composableBuilder(
    column: $table.endingCapital,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get riskRuleViolations => $composableBuilder(
    column: $table.riskRuleViolations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tradesJson => $composableBuilder(
    column: $table.tradesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReplaySessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReplaySessionsTable> {
  $$ReplaySessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startingCapital => $composableBuilder(
    column: $table.startingCapital,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endingCapital => $composableBuilder(
    column: $table.endingCapital,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get riskRuleViolations => $composableBuilder(
    column: $table.riskRuleViolations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tradesJson => $composableBuilder(
    column: $table.tradesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReplaySessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReplaySessionsTable> {
  $$ReplaySessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get seed =>
      $composableBuilder(column: $table.seed, builder: (column) => column);

  GeneratedColumn<int> get startingCapital => $composableBuilder(
    column: $table.startingCapital,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endingCapital => $composableBuilder(
    column: $table.endingCapital,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxDrawdownPct => $composableBuilder(
    column: $table.maxDrawdownPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get riskRuleViolations => $composableBuilder(
    column: $table.riskRuleViolations,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tradesJson => $composableBuilder(
    column: $table.tradesJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => column);
}

class $$ReplaySessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReplaySessionsTable,
          ReplaySession,
          $$ReplaySessionsTableFilterComposer,
          $$ReplaySessionsTableOrderingComposer,
          $$ReplaySessionsTableAnnotationComposer,
          $$ReplaySessionsTableCreateCompanionBuilder,
          $$ReplaySessionsTableUpdateCompanionBuilder,
          (
            ReplaySession,
            BaseReferences<_$AppDatabase, $ReplaySessionsTable, ReplaySession>,
          ),
          ReplaySession,
          PrefetchHooks Function()
        > {
  $$ReplaySessionsTableTableManager(
    _$AppDatabase db,
    $ReplaySessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReplaySessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReplaySessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReplaySessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> seed = const Value.absent(),
                Value<int> startingCapital = const Value.absent(),
                Value<int> endingCapital = const Value.absent(),
                Value<double> maxDrawdownPct = const Value.absent(),
                Value<int> riskRuleViolations = const Value.absent(),
                Value<String> tradesJson = const Value.absent(),
                Value<DateTime> playedAt = const Value.absent(),
              }) => ReplaySessionsCompanion(
                id: id,
                seed: seed,
                startingCapital: startingCapital,
                endingCapital: endingCapital,
                maxDrawdownPct: maxDrawdownPct,
                riskRuleViolations: riskRuleViolations,
                tradesJson: tradesJson,
                playedAt: playedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int seed,
                required int startingCapital,
                required int endingCapital,
                required double maxDrawdownPct,
                required int riskRuleViolations,
                required String tradesJson,
                required DateTime playedAt,
              }) => ReplaySessionsCompanion.insert(
                id: id,
                seed: seed,
                startingCapital: startingCapital,
                endingCapital: endingCapital,
                maxDrawdownPct: maxDrawdownPct,
                riskRuleViolations: riskRuleViolations,
                tradesJson: tradesJson,
                playedAt: playedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReplaySessionsTable, ReplaySession>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReplaySessionsTable,
                    ReplaySession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReplaySessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReplaySessionsTable,
      ReplaySession,
      $$ReplaySessionsTableFilterComposer,
      $$ReplaySessionsTableOrderingComposer,
      $$ReplaySessionsTableAnnotationComposer,
      $$ReplaySessionsTableCreateCompanionBuilder,
      $$ReplaySessionsTableUpdateCompanionBuilder,
      (
        ReplaySession,
        BaseReferences<_$AppDatabase, $ReplaySessionsTable, ReplaySession>,
      ),
      ReplaySession,
      PrefetchHooks Function()
    >;
typedef $$ReplayInProgressTableCreateCompanionBuilder =
    ReplayInProgressCompanion Function({
      Value<int> id,
      required int seed,
      required int candleIndex,
      required int cash,
      Value<String?> positionJson,
      required String ordersJson,
      required DateTime savedAt,
    });
typedef $$ReplayInProgressTableUpdateCompanionBuilder =
    ReplayInProgressCompanion Function({
      Value<int> id,
      Value<int> seed,
      Value<int> candleIndex,
      Value<int> cash,
      Value<String?> positionJson,
      Value<String> ordersJson,
      Value<DateTime> savedAt,
    });

class $$ReplayInProgressTableFilterComposer
    extends Composer<_$AppDatabase, $ReplayInProgressTable> {
  $$ReplayInProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get candleIndex => $composableBuilder(
    column: $table.candleIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cash => $composableBuilder(
    column: $table.cash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get positionJson => $composableBuilder(
    column: $table.positionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ordersJson => $composableBuilder(
    column: $table.ordersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReplayInProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $ReplayInProgressTable> {
  $$ReplayInProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seed => $composableBuilder(
    column: $table.seed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get candleIndex => $composableBuilder(
    column: $table.candleIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cash => $composableBuilder(
    column: $table.cash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positionJson => $composableBuilder(
    column: $table.positionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ordersJson => $composableBuilder(
    column: $table.ordersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReplayInProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReplayInProgressTable> {
  $$ReplayInProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get seed =>
      $composableBuilder(column: $table.seed, builder: (column) => column);

  GeneratedColumn<int> get candleIndex => $composableBuilder(
    column: $table.candleIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cash =>
      $composableBuilder(column: $table.cash, builder: (column) => column);

  GeneratedColumn<String> get positionJson => $composableBuilder(
    column: $table.positionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ordersJson => $composableBuilder(
    column: $table.ordersJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$ReplayInProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReplayInProgressTable,
          ReplayInProgressData,
          $$ReplayInProgressTableFilterComposer,
          $$ReplayInProgressTableOrderingComposer,
          $$ReplayInProgressTableAnnotationComposer,
          $$ReplayInProgressTableCreateCompanionBuilder,
          $$ReplayInProgressTableUpdateCompanionBuilder,
          (
            ReplayInProgressData,
            BaseReferences<
              _$AppDatabase,
              $ReplayInProgressTable,
              ReplayInProgressData
            >,
          ),
          ReplayInProgressData,
          PrefetchHooks Function()
        > {
  $$ReplayInProgressTableTableManager(
    _$AppDatabase db,
    $ReplayInProgressTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReplayInProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReplayInProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReplayInProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> seed = const Value.absent(),
                Value<int> candleIndex = const Value.absent(),
                Value<int> cash = const Value.absent(),
                Value<String?> positionJson = const Value.absent(),
                Value<String> ordersJson = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
              }) => ReplayInProgressCompanion(
                id: id,
                seed: seed,
                candleIndex: candleIndex,
                cash: cash,
                positionJson: positionJson,
                ordersJson: ordersJson,
                savedAt: savedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int seed,
                required int candleIndex,
                required int cash,
                Value<String?> positionJson = const Value.absent(),
                required String ordersJson,
                required DateTime savedAt,
              }) => ReplayInProgressCompanion.insert(
                id: id,
                seed: seed,
                candleIndex: candleIndex,
                cash: cash,
                positionJson: positionJson,
                ordersJson: ordersJson,
                savedAt: savedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReplayInProgressTable, ReplayInProgressData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ReplayInProgressTable,
                    ReplayInProgressData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReplayInProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReplayInProgressTable,
      ReplayInProgressData,
      $$ReplayInProgressTableFilterComposer,
      $$ReplayInProgressTableOrderingComposer,
      $$ReplayInProgressTableAnnotationComposer,
      $$ReplayInProgressTableCreateCompanionBuilder,
      $$ReplayInProgressTableUpdateCompanionBuilder,
      (
        ReplayInProgressData,
        BaseReferences<
          _$AppDatabase,
          $ReplayInProgressTable,
          ReplayInProgressData
        >,
      ),
      ReplayInProgressData,
      PrefetchHooks Function()
    >;
typedef $$ActiveSessionTableCreateCompanionBuilder =
    ActiveSessionCompanion Function({
      Value<int> id,
      required String route,
      Value<String?> drillId,
      required int stepIndex,
      required String answersJson,
      required DateTime startedAt,
    });
typedef $$ActiveSessionTableUpdateCompanionBuilder =
    ActiveSessionCompanion Function({
      Value<int> id,
      Value<String> route,
      Value<String?> drillId,
      Value<int> stepIndex,
      Value<String> answersJson,
      Value<DateTime> startedAt,
    });

class $$ActiveSessionTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveSessionTable> {
  $$ActiveSessionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActiveSessionTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveSessionTable> {
  $$ActiveSessionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drillId => $composableBuilder(
    column: $table.drillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActiveSessionTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveSessionTable> {
  $$ActiveSessionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get drillId =>
      $composableBuilder(column: $table.drillId, builder: (column) => column);

  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);
}

class $$ActiveSessionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveSessionTable,
          ActiveSessionData,
          $$ActiveSessionTableFilterComposer,
          $$ActiveSessionTableOrderingComposer,
          $$ActiveSessionTableAnnotationComposer,
          $$ActiveSessionTableCreateCompanionBuilder,
          $$ActiveSessionTableUpdateCompanionBuilder,
          (
            ActiveSessionData,
            BaseReferences<
              _$AppDatabase,
              $ActiveSessionTable,
              ActiveSessionData
            >,
          ),
          ActiveSessionData,
          PrefetchHooks Function()
        > {
  $$ActiveSessionTableTableManager(_$AppDatabase db, $ActiveSessionTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveSessionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveSessionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveSessionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> route = const Value.absent(),
                Value<String?> drillId = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<String> answersJson = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
              }) => ActiveSessionCompanion(
                id: id,
                route: route,
                drillId: drillId,
                stepIndex: stepIndex,
                answersJson: answersJson,
                startedAt: startedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String route,
                Value<String?> drillId = const Value.absent(),
                required int stepIndex,
                required String answersJson,
                required DateTime startedAt,
              }) => ActiveSessionCompanion.insert(
                id: id,
                route: route,
                drillId: drillId,
                stepIndex: stepIndex,
                answersJson: answersJson,
                startedAt: startedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActiveSessionTable, ActiveSessionData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ActiveSessionTable,
                    ActiveSessionData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActiveSessionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveSessionTable,
      ActiveSessionData,
      $$ActiveSessionTableFilterComposer,
      $$ActiveSessionTableOrderingComposer,
      $$ActiveSessionTableAnnotationComposer,
      $$ActiveSessionTableCreateCompanionBuilder,
      $$ActiveSessionTableUpdateCompanionBuilder,
      (
        ActiveSessionData,
        BaseReferences<_$AppDatabase, $ActiveSessionTable, ActiveSessionData>,
      ),
      ActiveSessionData,
      PrefetchHooks Function()
    >;
typedef $$PlacementResultsTableCreateCompanionBuilder =
    PlacementResultsCompanion Function({
      Value<int> id,
      required String scoreByAreaJson,
      required String suggestedModuleId,
      required DateTime takenAt,
    });
typedef $$PlacementResultsTableUpdateCompanionBuilder =
    PlacementResultsCompanion Function({
      Value<int> id,
      Value<String> scoreByAreaJson,
      Value<String> suggestedModuleId,
      Value<DateTime> takenAt,
    });

class $$PlacementResultsTableFilterComposer
    extends Composer<_$AppDatabase, $PlacementResultsTable> {
  $$PlacementResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scoreByAreaJson => $composableBuilder(
    column: $table.scoreByAreaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suggestedModuleId => $composableBuilder(
    column: $table.suggestedModuleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlacementResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlacementResultsTable> {
  $$PlacementResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scoreByAreaJson => $composableBuilder(
    column: $table.scoreByAreaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suggestedModuleId => $composableBuilder(
    column: $table.suggestedModuleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlacementResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlacementResultsTable> {
  $$PlacementResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scoreByAreaJson => $composableBuilder(
    column: $table.scoreByAreaJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get suggestedModuleId => $composableBuilder(
    column: $table.suggestedModuleId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);
}

class $$PlacementResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlacementResultsTable,
          PlacementResult,
          $$PlacementResultsTableFilterComposer,
          $$PlacementResultsTableOrderingComposer,
          $$PlacementResultsTableAnnotationComposer,
          $$PlacementResultsTableCreateCompanionBuilder,
          $$PlacementResultsTableUpdateCompanionBuilder,
          (
            PlacementResult,
            BaseReferences<
              _$AppDatabase,
              $PlacementResultsTable,
              PlacementResult
            >,
          ),
          PlacementResult,
          PrefetchHooks Function()
        > {
  $$PlacementResultsTableTableManager(
    _$AppDatabase db,
    $PlacementResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlacementResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlacementResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlacementResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> scoreByAreaJson = const Value.absent(),
                Value<String> suggestedModuleId = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
              }) => PlacementResultsCompanion(
                id: id,
                scoreByAreaJson: scoreByAreaJson,
                suggestedModuleId: suggestedModuleId,
                takenAt: takenAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String scoreByAreaJson,
                required String suggestedModuleId,
                required DateTime takenAt,
              }) => PlacementResultsCompanion.insert(
                id: id,
                scoreByAreaJson: scoreByAreaJson,
                suggestedModuleId: suggestedModuleId,
                takenAt: takenAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlacementResultsTable, PlacementResult>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PlacementResultsTable,
                    PlacementResult
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlacementResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlacementResultsTable,
      PlacementResult,
      $$PlacementResultsTableFilterComposer,
      $$PlacementResultsTableOrderingComposer,
      $$PlacementResultsTableAnnotationComposer,
      $$PlacementResultsTableCreateCompanionBuilder,
      $$PlacementResultsTableUpdateCompanionBuilder,
      (
        PlacementResult,
        BaseReferences<_$AppDatabase, $PlacementResultsTable, PlacementResult>,
      ),
      PlacementResult,
      PrefetchHooks Function()
    >;
typedef $$UserPrefsTableCreateCompanionBuilder = UserPrefsCompanion Function({
  Value<int> id,
  required bool onboardingDone,
  Value<DateTime?> disclaimerAcceptedAt,
  Value<DateTime?> fno18ConfirmedAt,
  required int dailyGoalMin,
  Value<String?> suggestedStartModuleId,
  required String themeMode,
  required bool hapticsOn,
  required bool reduceMotionFollowSystem,
  required bool notificationsOn,
  required String reminderTime,
  required bool analyticsOptOut,
  required bool crashReportsOptOut,
  required bool courseCompleted,
  required bool capstoneCompleted,
  required String contentPackVersionsJson,
  required String schemaNote,
});
typedef $$UserPrefsTableUpdateCompanionBuilder = UserPrefsCompanion Function({
  Value<int> id,
  Value<bool> onboardingDone,
  Value<DateTime?> disclaimerAcceptedAt,
  Value<DateTime?> fno18ConfirmedAt,
  Value<int> dailyGoalMin,
  Value<String?> suggestedStartModuleId,
  Value<String> themeMode,
  Value<bool> hapticsOn,
  Value<bool> reduceMotionFollowSystem,
  Value<bool> notificationsOn,
  Value<String> reminderTime,
  Value<bool> analyticsOptOut,
  Value<bool> crashReportsOptOut,
  Value<bool> courseCompleted,
  Value<bool> capstoneCompleted,
  Value<String> contentPackVersionsJson,
  Value<String> schemaNote,
});

class $$UserPrefsTableFilterComposer
    extends Composer<_$AppDatabase, $UserPrefsTable> {
  $$UserPrefsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fno18ConfirmedAt => $composableBuilder(
    column: $table.fno18ConfirmedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyGoalMin => $composableBuilder(
    column: $table.dailyGoalMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suggestedStartModuleId => $composableBuilder(
    column: $table.suggestedStartModuleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticsOn => $composableBuilder(
    column: $table.hapticsOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reduceMotionFollowSystem => $composableBuilder(
    column: $table.reduceMotionFollowSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsOn => $composableBuilder(
    column: $table.notificationsOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get analyticsOptOut => $composableBuilder(
    column: $table.analyticsOptOut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get crashReportsOptOut => $composableBuilder(
    column: $table.crashReportsOptOut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get courseCompleted => $composableBuilder(
    column: $table.courseCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get capstoneCompleted => $composableBuilder(
    column: $table.capstoneCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentPackVersionsJson => $composableBuilder(
    column: $table.contentPackVersionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schemaNote => $composableBuilder(
    column: $table.schemaNote,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPrefsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPrefsTable> {
  $$UserPrefsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fno18ConfirmedAt => $composableBuilder(
    column: $table.fno18ConfirmedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyGoalMin => $composableBuilder(
    column: $table.dailyGoalMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suggestedStartModuleId => $composableBuilder(
    column: $table.suggestedStartModuleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticsOn => $composableBuilder(
    column: $table.hapticsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reduceMotionFollowSystem => $composableBuilder(
    column: $table.reduceMotionFollowSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsOn => $composableBuilder(
    column: $table.notificationsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get analyticsOptOut => $composableBuilder(
    column: $table.analyticsOptOut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get crashReportsOptOut => $composableBuilder(
    column: $table.crashReportsOptOut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get courseCompleted => $composableBuilder(
    column: $table.courseCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get capstoneCompleted => $composableBuilder(
    column: $table.capstoneCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentPackVersionsJson => $composableBuilder(
    column: $table.contentPackVersionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schemaNote => $composableBuilder(
    column: $table.schemaNote,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPrefsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPrefsTable> {
  $$UserPrefsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fno18ConfirmedAt => $composableBuilder(
    column: $table.fno18ConfirmedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyGoalMin => $composableBuilder(
    column: $table.dailyGoalMin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get suggestedStartModuleId => $composableBuilder(
    column: $table.suggestedStartModuleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get hapticsOn =>
      $composableBuilder(column: $table.hapticsOn, builder: (column) => column);

  GeneratedColumn<bool> get reduceMotionFollowSystem => $composableBuilder(
    column: $table.reduceMotionFollowSystem,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsOn => $composableBuilder(
    column: $table.notificationsOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get analyticsOptOut => $composableBuilder(
    column: $table.analyticsOptOut,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get crashReportsOptOut => $composableBuilder(
    column: $table.crashReportsOptOut,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get courseCompleted => $composableBuilder(
    column: $table.courseCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get capstoneCompleted => $composableBuilder(
    column: $table.capstoneCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentPackVersionsJson => $composableBuilder(
    column: $table.contentPackVersionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get schemaNote => $composableBuilder(
    column: $table.schemaNote,
    builder: (column) => column,
  );
}

class $$UserPrefsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPrefsTable,
          UserPref,
          $$UserPrefsTableFilterComposer,
          $$UserPrefsTableOrderingComposer,
          $$UserPrefsTableAnnotationComposer,
          $$UserPrefsTableCreateCompanionBuilder,
          $$UserPrefsTableUpdateCompanionBuilder,
          (UserPref, BaseReferences<_$AppDatabase, $UserPrefsTable, UserPref>),
          UserPref,
          PrefetchHooks Function()
        > {
  $$UserPrefsTableTableManager(_$AppDatabase db, $UserPrefsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPrefsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPrefsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPrefsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
                Value<DateTime?> fno18ConfirmedAt = const Value.absent(),
                Value<int> dailyGoalMin = const Value.absent(),
                Value<String?> suggestedStartModuleId = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> hapticsOn = const Value.absent(),
                Value<bool> reduceMotionFollowSystem = const Value.absent(),
                Value<bool> notificationsOn = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<bool> analyticsOptOut = const Value.absent(),
                Value<bool> crashReportsOptOut = const Value.absent(),
                Value<bool> courseCompleted = const Value.absent(),
                Value<bool> capstoneCompleted = const Value.absent(),
                Value<String> contentPackVersionsJson = const Value.absent(),
                Value<String> schemaNote = const Value.absent(),
              }) => UserPrefsCompanion(
                id: id,
                onboardingDone: onboardingDone,
                disclaimerAcceptedAt: disclaimerAcceptedAt,
                fno18ConfirmedAt: fno18ConfirmedAt,
                dailyGoalMin: dailyGoalMin,
                suggestedStartModuleId: suggestedStartModuleId,
                themeMode: themeMode,
                hapticsOn: hapticsOn,
                reduceMotionFollowSystem: reduceMotionFollowSystem,
                notificationsOn: notificationsOn,
                reminderTime: reminderTime,
                analyticsOptOut: analyticsOptOut,
                crashReportsOptOut: crashReportsOptOut,
                courseCompleted: courseCompleted,
                capstoneCompleted: capstoneCompleted,
                contentPackVersionsJson: contentPackVersionsJson,
                schemaNote: schemaNote,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required bool onboardingDone,
                Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
                Value<DateTime?> fno18ConfirmedAt = const Value.absent(),
                required int dailyGoalMin,
                Value<String?> suggestedStartModuleId = const Value.absent(),
                required String themeMode,
                required bool hapticsOn,
                required bool reduceMotionFollowSystem,
                required bool notificationsOn,
                required String reminderTime,
                required bool analyticsOptOut,
                required bool crashReportsOptOut,
                required bool courseCompleted,
                required bool capstoneCompleted,
                required String contentPackVersionsJson,
                required String schemaNote,
              }) => UserPrefsCompanion.insert(
                id: id,
                onboardingDone: onboardingDone,
                disclaimerAcceptedAt: disclaimerAcceptedAt,
                fno18ConfirmedAt: fno18ConfirmedAt,
                dailyGoalMin: dailyGoalMin,
                suggestedStartModuleId: suggestedStartModuleId,
                themeMode: themeMode,
                hapticsOn: hapticsOn,
                reduceMotionFollowSystem: reduceMotionFollowSystem,
                notificationsOn: notificationsOn,
                reminderTime: reminderTime,
                analyticsOptOut: analyticsOptOut,
                crashReportsOptOut: crashReportsOptOut,
                courseCompleted: courseCompleted,
                capstoneCompleted: capstoneCompleted,
                contentPackVersionsJson: contentPackVersionsJson,
                schemaNote: schemaNote,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserPrefsTable, UserPref>(table),
                  BaseReferences<_$AppDatabase, $UserPrefsTable, UserPref>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPrefsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPrefsTable,
      UserPref,
      $$UserPrefsTableFilterComposer,
      $$UserPrefsTableOrderingComposer,
      $$UserPrefsTableAnnotationComposer,
      $$UserPrefsTableCreateCompanionBuilder,
      $$UserPrefsTableUpdateCompanionBuilder,
      (UserPref, BaseReferences<_$AppDatabase, $UserPrefsTable, UserPref>),
      UserPref,
      PrefetchHooks Function()
    >;
typedef $$ContentOverridesTableCreateCompanionBuilder =
    ContentOverridesCompanion Function({
      required String packId,
      required String version,
      required String sha256,
      required String localPath,
      required DateTime installedAt,
      Value<int> rowid,
    });
typedef $$ContentOverridesTableUpdateCompanionBuilder =
    ContentOverridesCompanion Function({
      Value<String> packId,
      Value<String> version,
      Value<String> sha256,
      Value<String> localPath,
      Value<DateTime> installedAt,
      Value<int> rowid,
    });

class $$ContentOverridesTableFilterComposer
    extends Composer<_$AppDatabase, $ContentOverridesTable> {
  $$ContentOverridesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentOverridesTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentOverridesTable> {
  $$ContentOverridesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get packId => $composableBuilder(
    column: $table.packId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentOverridesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentOverridesTable> {
  $$ContentOverridesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get packId =>
      $composableBuilder(column: $table.packId, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => column,
  );
}

class $$ContentOverridesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentOverridesTable,
          ContentOverride,
          $$ContentOverridesTableFilterComposer,
          $$ContentOverridesTableOrderingComposer,
          $$ContentOverridesTableAnnotationComposer,
          $$ContentOverridesTableCreateCompanionBuilder,
          $$ContentOverridesTableUpdateCompanionBuilder,
          (
            ContentOverride,
            BaseReferences<
              _$AppDatabase,
              $ContentOverridesTable,
              ContentOverride
            >,
          ),
          ContentOverride,
          PrefetchHooks Function()
        > {
  $$ContentOverridesTableTableManager(
    _$AppDatabase db,
    $ContentOverridesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentOverridesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentOverridesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentOverridesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> packId = const Value.absent(),
                Value<String> version = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<DateTime> installedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentOverridesCompanion(
                packId: packId,
                version: version,
                sha256: sha256,
                localPath: localPath,
                installedAt: installedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String packId,
                required String version,
                required String sha256,
                required String localPath,
                required DateTime installedAt,
                Value<int> rowid = const Value.absent(),
              }) => ContentOverridesCompanion.insert(
                packId: packId,
                version: version,
                sha256: sha256,
                localPath: localPath,
                installedAt: installedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContentOverridesTable, ContentOverride>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ContentOverridesTable,
                    ContentOverride
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentOverridesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentOverridesTable,
      ContentOverride,
      $$ContentOverridesTableFilterComposer,
      $$ContentOverridesTableOrderingComposer,
      $$ContentOverridesTableAnnotationComposer,
      $$ContentOverridesTableCreateCompanionBuilder,
      $$ContentOverridesTableUpdateCompanionBuilder,
      (
        ContentOverride,
        BaseReferences<_$AppDatabase, $ContentOverridesTable, ContentOverride>,
      ),
      ContentOverride,
      PrefetchHooks Function()
    >;
typedef $$InstallInfoTableCreateCompanionBuilder =
    InstallInfoCompanion Function({
      Value<int> id,
      required String installId,
      required DateTime installedAt,
      required int sessionCount,
      required bool firstSessionDone,
      Value<DateTime?> onboardingCompletedAt,
      required String lastRetentionBucketSent,
    });
typedef $$InstallInfoTableUpdateCompanionBuilder =
    InstallInfoCompanion Function({
      Value<int> id,
      Value<String> installId,
      Value<DateTime> installedAt,
      Value<int> sessionCount,
      Value<bool> firstSessionDone,
      Value<DateTime?> onboardingCompletedAt,
      Value<String> lastRetentionBucketSent,
    });

class $$InstallInfoTableFilterComposer
    extends Composer<_$AppDatabase, $InstallInfoTable> {
  $$InstallInfoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get installId => $composableBuilder(
    column: $table.installId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionCount => $composableBuilder(
    column: $table.sessionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get firstSessionDone => $composableBuilder(
    column: $table.firstSessionDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastRetentionBucketSent => $composableBuilder(
    column: $table.lastRetentionBucketSent,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstallInfoTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallInfoTable> {
  $$InstallInfoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get installId => $composableBuilder(
    column: $table.installId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionCount => $composableBuilder(
    column: $table.sessionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get firstSessionDone => $composableBuilder(
    column: $table.firstSessionDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastRetentionBucketSent => $composableBuilder(
    column: $table.lastRetentionBucketSent,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstallInfoTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallInfoTable> {
  $$InstallInfoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get installId =>
      $composableBuilder(column: $table.installId, builder: (column) => column);

  GeneratedColumn<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionCount => $composableBuilder(
    column: $table.sessionCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get firstSessionDone => $composableBuilder(
    column: $table.firstSessionDone,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastRetentionBucketSent => $composableBuilder(
    column: $table.lastRetentionBucketSent,
    builder: (column) => column,
  );
}

class $$InstallInfoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstallInfoTable,
          InstallInfoData,
          $$InstallInfoTableFilterComposer,
          $$InstallInfoTableOrderingComposer,
          $$InstallInfoTableAnnotationComposer,
          $$InstallInfoTableCreateCompanionBuilder,
          $$InstallInfoTableUpdateCompanionBuilder,
          (
            InstallInfoData,
            BaseReferences<_$AppDatabase, $InstallInfoTable, InstallInfoData>,
          ),
          InstallInfoData,
          PrefetchHooks Function()
        > {
  $$InstallInfoTableTableManager(_$AppDatabase db, $InstallInfoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallInfoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallInfoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstallInfoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> installId = const Value.absent(),
                Value<DateTime> installedAt = const Value.absent(),
                Value<int> sessionCount = const Value.absent(),
                Value<bool> firstSessionDone = const Value.absent(),
                Value<DateTime?> onboardingCompletedAt = const Value.absent(),
                Value<String> lastRetentionBucketSent = const Value.absent(),
              }) => InstallInfoCompanion(
                id: id,
                installId: installId,
                installedAt: installedAt,
                sessionCount: sessionCount,
                firstSessionDone: firstSessionDone,
                onboardingCompletedAt: onboardingCompletedAt,
                lastRetentionBucketSent: lastRetentionBucketSent,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String installId,
                required DateTime installedAt,
                required int sessionCount,
                required bool firstSessionDone,
                Value<DateTime?> onboardingCompletedAt = const Value.absent(),
                required String lastRetentionBucketSent,
              }) => InstallInfoCompanion.insert(
                id: id,
                installId: installId,
                installedAt: installedAt,
                sessionCount: sessionCount,
                firstSessionDone: firstSessionDone,
                onboardingCompletedAt: onboardingCompletedAt,
                lastRetentionBucketSent: lastRetentionBucketSent,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstallInfoTable, InstallInfoData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InstallInfoTable,
                    InstallInfoData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstallInfoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstallInfoTable,
      InstallInfoData,
      $$InstallInfoTableFilterComposer,
      $$InstallInfoTableOrderingComposer,
      $$InstallInfoTableAnnotationComposer,
      $$InstallInfoTableCreateCompanionBuilder,
      $$InstallInfoTableUpdateCompanionBuilder,
      (
        InstallInfoData,
        BaseReferences<_$AppDatabase, $InstallInfoTable, InstallInfoData>,
      ),
      InstallInfoData,
      PrefetchHooks Function()
    >;
typedef $$AnalyticsQueueTableCreateCompanionBuilder =
    AnalyticsQueueCompanion Function({
      Value<int> id,
      required String eventName,
      required String propsJson,
      required DateTime createdAt,
    });
typedef $$AnalyticsQueueTableUpdateCompanionBuilder =
    AnalyticsQueueCompanion Function({
      Value<int> id,
      Value<String> eventName,
      Value<String> propsJson,
      Value<DateTime> createdAt,
    });

class $$AnalyticsQueueTableFilterComposer
    extends Composer<_$AppDatabase, $AnalyticsQueueTable> {
  $$AnalyticsQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventName => $composableBuilder(
    column: $table.eventName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propsJson => $composableBuilder(
    column: $table.propsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnalyticsQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $AnalyticsQueueTable> {
  $$AnalyticsQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventName => $composableBuilder(
    column: $table.eventName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propsJson => $composableBuilder(
    column: $table.propsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnalyticsQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnalyticsQueueTable> {
  $$AnalyticsQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventName =>
      $composableBuilder(column: $table.eventName, builder: (column) => column);

  GeneratedColumn<String> get propsJson =>
      $composableBuilder(column: $table.propsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AnalyticsQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalyticsQueueTable,
          AnalyticsQueueData,
          $$AnalyticsQueueTableFilterComposer,
          $$AnalyticsQueueTableOrderingComposer,
          $$AnalyticsQueueTableAnnotationComposer,
          $$AnalyticsQueueTableCreateCompanionBuilder,
          $$AnalyticsQueueTableUpdateCompanionBuilder,
          (
            AnalyticsQueueData,
            BaseReferences<
              _$AppDatabase,
              $AnalyticsQueueTable,
              AnalyticsQueueData
            >,
          ),
          AnalyticsQueueData,
          PrefetchHooks Function()
        > {
  $$AnalyticsQueueTableTableManager(
    _$AppDatabase db,
    $AnalyticsQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnalyticsQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnalyticsQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnalyticsQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> eventName = const Value.absent(),
                Value<String> propsJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AnalyticsQueueCompanion(
                id: id,
                eventName: eventName,
                propsJson: propsJson,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String eventName,
                required String propsJson,
                required DateTime createdAt,
              }) => AnalyticsQueueCompanion.insert(
                id: id,
                eventName: eventName,
                propsJson: propsJson,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnalyticsQueueTable, AnalyticsQueueData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AnalyticsQueueTable,
                    AnalyticsQueueData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnalyticsQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalyticsQueueTable,
      AnalyticsQueueData,
      $$AnalyticsQueueTableFilterComposer,
      $$AnalyticsQueueTableOrderingComposer,
      $$AnalyticsQueueTableAnnotationComposer,
      $$AnalyticsQueueTableCreateCompanionBuilder,
      $$AnalyticsQueueTableUpdateCompanionBuilder,
      (
        AnalyticsQueueData,
        BaseReferences<_$AppDatabase, $AnalyticsQueueTable, AnalyticsQueueData>,
      ),
      AnalyticsQueueData,
      PrefetchHooks Function()
    >;
typedef $$AdFrequencyStateTableCreateCompanionBuilder =
    AdFrequencyStateCompanion Function({
      Value<int> id,
      required String dayYmd,
      required int shownToday,
      required int shownThisSession,
      Value<DateTime?> lastShownAt,
      required int rewardedToday,
    });
typedef $$AdFrequencyStateTableUpdateCompanionBuilder =
    AdFrequencyStateCompanion Function({
      Value<int> id,
      Value<String> dayYmd,
      Value<int> shownToday,
      Value<int> shownThisSession,
      Value<DateTime?> lastShownAt,
      Value<int> rewardedToday,
    });

class $$AdFrequencyStateTableFilterComposer
    extends Composer<_$AppDatabase, $AdFrequencyStateTable> {
  $$AdFrequencyStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dayYmd => $composableBuilder(
    column: $table.dayYmd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shownToday => $composableBuilder(
    column: $table.shownToday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shownThisSession => $composableBuilder(
    column: $table.shownThisSession,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastShownAt => $composableBuilder(
    column: $table.lastShownAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rewardedToday => $composableBuilder(
    column: $table.rewardedToday,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AdFrequencyStateTableOrderingComposer
    extends Composer<_$AppDatabase, $AdFrequencyStateTable> {
  $$AdFrequencyStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dayYmd => $composableBuilder(
    column: $table.dayYmd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shownToday => $composableBuilder(
    column: $table.shownToday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shownThisSession => $composableBuilder(
    column: $table.shownThisSession,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastShownAt => $composableBuilder(
    column: $table.lastShownAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rewardedToday => $composableBuilder(
    column: $table.rewardedToday,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdFrequencyStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdFrequencyStateTable> {
  $$AdFrequencyStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayYmd =>
      $composableBuilder(column: $table.dayYmd, builder: (column) => column);

  GeneratedColumn<int> get shownToday => $composableBuilder(
    column: $table.shownToday,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shownThisSession => $composableBuilder(
    column: $table.shownThisSession,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastShownAt => $composableBuilder(
    column: $table.lastShownAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rewardedToday => $composableBuilder(
    column: $table.rewardedToday,
    builder: (column) => column,
  );
}

class $$AdFrequencyStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdFrequencyStateTable,
          AdFrequencyStateData,
          $$AdFrequencyStateTableFilterComposer,
          $$AdFrequencyStateTableOrderingComposer,
          $$AdFrequencyStateTableAnnotationComposer,
          $$AdFrequencyStateTableCreateCompanionBuilder,
          $$AdFrequencyStateTableUpdateCompanionBuilder,
          (
            AdFrequencyStateData,
            BaseReferences<
              _$AppDatabase,
              $AdFrequencyStateTable,
              AdFrequencyStateData
            >,
          ),
          AdFrequencyStateData,
          PrefetchHooks Function()
        > {
  $$AdFrequencyStateTableTableManager(
    _$AppDatabase db,
    $AdFrequencyStateTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdFrequencyStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdFrequencyStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdFrequencyStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> dayYmd = const Value.absent(),
                Value<int> shownToday = const Value.absent(),
                Value<int> shownThisSession = const Value.absent(),
                Value<DateTime?> lastShownAt = const Value.absent(),
                Value<int> rewardedToday = const Value.absent(),
              }) => AdFrequencyStateCompanion(
                id: id,
                dayYmd: dayYmd,
                shownToday: shownToday,
                shownThisSession: shownThisSession,
                lastShownAt: lastShownAt,
                rewardedToday: rewardedToday,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String dayYmd,
                required int shownToday,
                required int shownThisSession,
                Value<DateTime?> lastShownAt = const Value.absent(),
                required int rewardedToday,
              }) => AdFrequencyStateCompanion.insert(
                id: id,
                dayYmd: dayYmd,
                shownToday: shownToday,
                shownThisSession: shownThisSession,
                lastShownAt: lastShownAt,
                rewardedToday: rewardedToday,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AdFrequencyStateTable, AdFrequencyStateData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AdFrequencyStateTable,
                    AdFrequencyStateData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdFrequencyStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdFrequencyStateTable,
      AdFrequencyStateData,
      $$AdFrequencyStateTableFilterComposer,
      $$AdFrequencyStateTableOrderingComposer,
      $$AdFrequencyStateTableAnnotationComposer,
      $$AdFrequencyStateTableCreateCompanionBuilder,
      $$AdFrequencyStateTableUpdateCompanionBuilder,
      (
        AdFrequencyStateData,
        BaseReferences<
          _$AppDatabase,
          $AdFrequencyStateTable,
          AdFrequencyStateData
        >,
      ),
      AdFrequencyStateData,
      PrefetchHooks Function()
    >;
typedef $$ConsentStateTableCreateCompanionBuilder =
    ConsentStateCompanion Function({
      Value<int> id,
      required String attStatus,
      required String adConsent,
      required bool adsPrivacyOptOut,
      required DateTime updatedAt,
    });
typedef $$ConsentStateTableUpdateCompanionBuilder =
    ConsentStateCompanion Function({
      Value<int> id,
      Value<String> attStatus,
      Value<String> adConsent,
      Value<bool> adsPrivacyOptOut,
      Value<DateTime> updatedAt,
    });

class $$ConsentStateTableFilterComposer
    extends Composer<_$AppDatabase, $ConsentStateTable> {
  $$ConsentStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attStatus => $composableBuilder(
    column: $table.attStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adConsent => $composableBuilder(
    column: $table.adConsent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get adsPrivacyOptOut => $composableBuilder(
    column: $table.adsPrivacyOptOut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsentStateTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsentStateTable> {
  $$ConsentStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attStatus => $composableBuilder(
    column: $table.attStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adConsent => $composableBuilder(
    column: $table.adConsent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get adsPrivacyOptOut => $composableBuilder(
    column: $table.adsPrivacyOptOut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsentStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsentStateTable> {
  $$ConsentStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get attStatus =>
      $composableBuilder(column: $table.attStatus, builder: (column) => column);

  GeneratedColumn<String> get adConsent =>
      $composableBuilder(column: $table.adConsent, builder: (column) => column);

  GeneratedColumn<bool> get adsPrivacyOptOut => $composableBuilder(
    column: $table.adsPrivacyOptOut,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ConsentStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsentStateTable,
          ConsentStateData,
          $$ConsentStateTableFilterComposer,
          $$ConsentStateTableOrderingComposer,
          $$ConsentStateTableAnnotationComposer,
          $$ConsentStateTableCreateCompanionBuilder,
          $$ConsentStateTableUpdateCompanionBuilder,
          (
            ConsentStateData,
            BaseReferences<_$AppDatabase, $ConsentStateTable, ConsentStateData>,
          ),
          ConsentStateData,
          PrefetchHooks Function()
        > {
  $$ConsentStateTableTableManager(_$AppDatabase db, $ConsentStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsentStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsentStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsentStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> attStatus = const Value.absent(),
                Value<String> adConsent = const Value.absent(),
                Value<bool> adsPrivacyOptOut = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ConsentStateCompanion(
                id: id,
                attStatus: attStatus,
                adConsent: adConsent,
                adsPrivacyOptOut: adsPrivacyOptOut,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String attStatus,
                required String adConsent,
                required bool adsPrivacyOptOut,
                required DateTime updatedAt,
              }) => ConsentStateCompanion.insert(
                id: id,
                attStatus: attStatus,
                adConsent: adConsent,
                adsPrivacyOptOut: adsPrivacyOptOut,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConsentStateTable, ConsentStateData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConsentStateTable,
                    ConsentStateData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsentStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsentStateTable,
      ConsentStateData,
      $$ConsentStateTableFilterComposer,
      $$ConsentStateTableOrderingComposer,
      $$ConsentStateTableAnnotationComposer,
      $$ConsentStateTableCreateCompanionBuilder,
      $$ConsentStateTableUpdateCompanionBuilder,
      (
        ConsentStateData,
        BaseReferences<_$AppDatabase, $ConsentStateTable, ConsentStateData>,
      ),
      ConsentStateData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ModuleProgressTableTableManager get moduleProgress =>
      $$ModuleProgressTableTableManager(_db, _db.moduleProgress);
  $$LessonProgressTableTableManager get lessonProgress =>
      $$LessonProgressTableTableManager(_db, _db.lessonProgress);
  $$DrillAttemptsTableTableManager get drillAttempts =>
      $$DrillAttemptsTableTableManager(_db, _db.drillAttempts);
  $$SrsReviewQueueTableTableManager get srsReviewQueue =>
      $$SrsReviewQueueTableTableManager(_db, _db.srsReviewQueue);
  $$DailyStreakLogTableTableManager get dailyStreakLog =>
      $$DailyStreakLogTableTableManager(_db, _db.dailyStreakLog);
  $$StreakStateTableTableManager get streakState =>
      $$StreakStateTableTableManager(_db, _db.streakState);
  $$DailyChallengeTableTableManager get dailyChallenge =>
      $$DailyChallengeTableTableManager(_db, _db.dailyChallenge);
  $$ReplaySessionsTableTableManager get replaySessions =>
      $$ReplaySessionsTableTableManager(_db, _db.replaySessions);
  $$ReplayInProgressTableTableManager get replayInProgress =>
      $$ReplayInProgressTableTableManager(_db, _db.replayInProgress);
  $$ActiveSessionTableTableManager get activeSession =>
      $$ActiveSessionTableTableManager(_db, _db.activeSession);
  $$PlacementResultsTableTableManager get placementResults =>
      $$PlacementResultsTableTableManager(_db, _db.placementResults);
  $$UserPrefsTableTableManager get userPrefs =>
      $$UserPrefsTableTableManager(_db, _db.userPrefs);
  $$ContentOverridesTableTableManager get contentOverrides =>
      $$ContentOverridesTableTableManager(_db, _db.contentOverrides);
  $$InstallInfoTableTableManager get installInfo =>
      $$InstallInfoTableTableManager(_db, _db.installInfo);
  $$AnalyticsQueueTableTableManager get analyticsQueue =>
      $$AnalyticsQueueTableTableManager(_db, _db.analyticsQueue);
  $$AdFrequencyStateTableTableManager get adFrequencyState =>
      $$AdFrequencyStateTableTableManager(_db, _db.adFrequencyState);
  $$ConsentStateTableTableManager get consentState =>
      $$ConsentStateTableTableManager(_db, _db.consentState);
}
