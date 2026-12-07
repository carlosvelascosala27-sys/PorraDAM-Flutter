import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:porra_dam/features/bienvenida/providers/alias_provider.dart';
import 'package:porra_dam/features/bienvenida/presentation/pantalla_bienvenida.dart';
import 'package:porra_dam/features/clasificacion/presentation/clasificacion_screen.dart';
import 'package:porra_dam/features/jornada/presentation/jornada_screen.dart';
import 'package:porra_dam/features/perfil/presentation/perfil_screen.dart';
import 'package:porra_dam/features/principal/presentation/pantalla_principal.dart';
import 'package:porra_dam/features/resultados/presentation/resultados_screen.dart';

// Todas las rutas (pantallas) de la app.
// Está en un Provider para que el redirect pueda leer el alias con "ref".
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/bienvenida', // la app empieza en la Bienvenida
    // redirect: go_router lo ejecuta ANTES de cada cambio de pantalla.
    // Si devuelve una ruta, te manda allí. Si devuelve null, te deja pasar.
    redirect: (context, state) {
      String alias = ref.read(aliasProvider);
      bool enBienvenida = state.matchedLocation == '/bienvenida';

      // Sin alias no puedes entrar en la app: a la Bienvenida
      if (alias.isEmpty && !enBienvenida) {
        return '/bienvenida';
      }
      // Con alias ya no tiene sentido volver a la Bienvenida: a la Jornada
      if (alias.isNotEmpty && enBienvenida) {
        return '/jornada';
      }
      return null; // todo bien, sigue a donde ibas
    },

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
