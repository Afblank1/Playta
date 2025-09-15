import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:playta/features/progress/application/xp_notifier.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final xpState = ref.watch(xpProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Playta Learning')),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Current XP: ${xpState.currentXp}'),
            Text('Streak: ${xpState.streak}'),
            ElevatedButton(
                onPressed: () => context.go('/lesson/intro'),
                child: const Text('Go to Intro Lesson'),
            ),
            ElevatedButton(
              onPressed: () => context.go('/progress'),
              child: const Text('Go to Progress'),
            ),
          ],
        ),
      ),
    );
  }
}