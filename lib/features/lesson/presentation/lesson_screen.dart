import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:playta/features/lesson/application/lesson_repository.dart' as lesson;
import 'package:playta/features/lesson/application/lesson_selection.dart';
import 'package:playta/features/lesson/domain/lesson_quizzes.dart';
import 'package:playta/features/progress/application/xp_notifier.dart';
import 'package:go_router/go_router.dart';

class LessonScreen extends ConsumerWidget {
  final String id;
  const LessonScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessonAsync = ref.watch(lesson.lessonProvider(id));
    final quiz = lessonQuizzes[id];

    return Scaffold(
      appBar: AppBar(title: Text('Lesson: $id')),
      body: lessonAsync.when(
        data: (md) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            MarkdownBody(data: md),
            if (quiz != null) ...[
              const SizedBox(height: 24),
              Text(quiz.question, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...List.generate(quiz.choices.length, (i) {
                final selected = ref.watch(selectedChoiceProvider(id));
                return RadioListTile<int>(
                  value: i,
                  groupValue: selected,
                  toggleable: true,
                  onChanged: (v) => ref.read(selectedChoiceProvider(id).notifier).state = v,
                  title: Text(quiz.choices[i]),
                );
              }),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () {
                  final selected = ref.read(selectedChoiceProvider(id));
                  if (selected == null) return;

                  final correct = selected == quiz.correctIndex;
                  ref.read(quizResultProvider(id).notifier).state = correct;

                  if (correct) {
                    ref.read(xpProvider.notifier).addXp(10);
                    ref.read(xpProvider.notifier).incrementStreak();
                  }
                },
                child: const Text('Check answer'),
              ),
              const SizedBox(height: 8),
              Consumer(builder: (context, ref, _) {
                final result = ref.watch(quizResultProvider(id));
                if (result == null) return const SizedBox.shrink();
                return Text(
                  result ? '✅ Correct! +10 XP' : '❌ Not quite. Try again.',
                  style: TextStyle(color: result ? Colors.green : Colors.red),
                );
              }),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/'),
                child: const Text('Back to Home'),
              ),
            ],
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Failed to load: $e')),
      ),
    );
  }
}