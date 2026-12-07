import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/jornada/data/cargar_partidos.dart';
import 'package:porra_dam/features/jornada/data/partido.dart';
import 'package:porra_dam/features/jornada/data/pronostico.dart';
import 'package:porra_dam/features/jornada/providers/pronosticos_provider.dart';
import 'package:porra_dam/features/resultados/data/puntos.dart';

// Suma de los puntos de todos los partidos YA JUGADOS.
// Es un FutureProvider porque los partidos se leen del JSON (eso tarda un poco).
// Como "escucha" a pronosticosProvider, si cambias un pronóstico en Jornada
// el total se vuelve a calcular solo.
final puntosTotalesProvider = FutureProvider<int>((ref) async {
  Map<int, Pronostico> pronosticos = ref.watch(pronosticosProvider);
  List<Partido> partidos = await cargarPartidos();

  int total = 0;
  for (Partido partido in partidos) {
    if (partido.jugado) {
      total += puntosDe(partido, pronosticos[partido.id]);
    }
  }
  return total;
});
