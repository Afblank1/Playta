import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedChoiceProvider = StateProvider.family<int?, String>((ref, lessonId) => null);

final quizResultProvider = StateProvider.family<bool?, String>((ref, lessonId) => null);