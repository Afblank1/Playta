import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final lessonRepositoryProvider = Provider<LessonRepository>((ref) {
  return LessonRepository();
});

class LessonRepository {
  Future<String> getLesson(String id) async {
    final lesson = await rootBundle.loadString('assets/lessons/$id.md');
    return lesson;
  }
}

final lessonProvider = FutureProvider.family<String, String>((ref, id) {
  final lessonRepository = ref.watch(lessonRepositoryProvider);
  return lessonRepository.getLesson(id);
});