import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rootlearn_stocks/app/providers.dart';
import 'package:rootlearn_stocks/features/lesson/data/progress_store.dart';

final progressTickProvider = NotifierProvider<ProgressTick, int>(
  ProgressTick.new,
);

class ProgressTick extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state += 1;
}

final learningSnapshotProvider = FutureProvider<LearningSnapshot>((ref) async {
  ref.watch(progressTickProvider);
  final config = ref.watch(appConfigProvider);
  final counts = <String, int>{
    for (final module in config.curriculum.modules)
      module.id: module.lessonCount,
  };
  return await ProgressStore(ref.watch(databaseProvider))
      .learning(lessonCounts: counts);
});
