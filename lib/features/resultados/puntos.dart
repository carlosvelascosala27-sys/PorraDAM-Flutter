import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/jornada/cargar_partidos.dart';
import 'package:porra_dam/features/jornada/partido.dart';
import 'package:porra_dam/features/jornada/pronostico.dart';
import 'package:porra_dam/features/jornada/pronosticos_provider.dart';

// Puntos que da UN partido según tu pronóstico:
//  - Resultado exacto: 8 puntos
//  - Si no: +2 si aciertas quién gana (1 X 2)
//           +2 si aciertas los goles del local
//           +2 si aciertas los goles del visitante
//  - Si el partido no se ha jugado o no has escrito el pronóstico: 0
int puntosDe(Partido partido, Pronostico? pronostico) {
  if (!partido.jugado || pronostico == null || !pronostico.completo) {
    return 0;
  }

  int realLocal = partido.golesLocal!; // "!" = sabemos que no es null
  int realVisitante = partido.golesVisitante!;
  int miLocal = pronostico.golesLocal!;
  int miVisitante = pronostico.golesVisitante!;

  // Exacto
  if (realLocal == miLocal && realVisitante == miVisitante) {
    return 8;
  }

  int puntos = 0;
  if (_signo(realLocal, realVisitante) == _signo(miLocal, miVisitante)) {
    puntos += 2;
  }
  if (realLocal == miLocal) {
    puntos += 2;
  }
  if (realVisitante == miVisitante) {
    puntos += 2;
  }
  return puntos;
}

// '1' si gana el local, '2' si gana el visitante, 'X' si empatan
String _signo(int local, int visitante) {
  if (local > visitante) return '1';
  if (local < visitante) return '2';
  return 'X';
}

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
