import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:playta/features/progress/application/xp_notifier.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xp = ref.watch(xpProvider.select((state) => state.currentXp));
    final streak = ref.watch(xpProvider.select((state) => state.streak));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('XP: $xp'),
            Text('Streak: $streak'),
            const SizedBox(height: 16),
            OutlinedButton(
          onPressed: () {
            ref.read(xpProvider.notifier).resetStreak();
            },
            child: const Text('Reset Streak (Dev Only)'),
          ),
        ],
        ),
      ),
    );
  }
}