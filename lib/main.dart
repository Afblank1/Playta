import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:playta/core/theme/app_theme.dart';
import 'package:playta/core/router/app_router.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}



class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Playta',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
    );
  }
}




