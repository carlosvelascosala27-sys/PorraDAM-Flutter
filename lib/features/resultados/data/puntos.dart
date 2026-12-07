import 'package:porra_dam/features/jornada/data/partido.dart';
import 'package:porra_dam/features/jornada/data/pronostico.dart';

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
