import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:porra_dam/features/bienvenida/pantalla_bienvenida.dart';
import 'package:porra_dam/features/clasificacion/clasificacion_screen.dart';
import 'package:porra_dam/features/jornada/jornada_screen.dart';
import 'package:porra_dam/features/perfil/perfil_screen.dart';
import 'package:porra_dam/features/principal/pantalla_principal.dart';
import 'package:porra_dam/features/resultados/resultados_screen.dart';

// Todas las rutas (pantallas) de la app.
// Lo metemos en un Provider para que, más adelante, el redirect
// pueda leer el alias desde aliasProvider (issue 3).
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/bienvenida', // la app empieza en la Bienvenida
    routes: [
      // Bienvenida va FUERA del ShellRoute: no lleva la barra de abajo
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const PantallaBienvenida(),
      ),

      // ShellRoute: "marco" común para las 4 pestañas.
      // PantallaPrincipal es el ÚNICO Scaffold con la barra de abajo,
      // y "child" es la pantalla de la ruta en la que estemos
      ShellRoute(
        builder: (context, state, child) => PantallaPrincipal(child: child),
        routes: [
          GoRoute(
            path: '/jornada',
            builder: (context, state) => const JornadaScreen(),
          ),
          GoRoute(
            path: '/resultados',
            builder: (context, state) => const ResultadosScreen(),
          ),
          GoRoute(
            path: '/clasificacion',
            builder: (context, state) => const ClasificacionScreen(),
          ),
          GoRoute(
            path: '/perfil',
            builder: (context, state) => const PerfilScreen(),
          ),
        ],
      ),
    ],
  );
});
