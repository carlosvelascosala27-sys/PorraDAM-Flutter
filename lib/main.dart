import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/app/router.dart';

void main() {
  // ProviderScope: hace falta para poder usar providers en toda la app
  runApp(const ProviderScope(child: MyApp()));
}

// ConsumerWidget (en vez de StatelessWidget) para poder leer providers con "ref"
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // MaterialApp.router: la navegación la lleva go_router
    return MaterialApp.router(
      title: 'Porra DAM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 218, 255, 6),
        ),
      ),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
