import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/jornada/data/pronostico.dart';

// Guarda los pronósticos del jugador.
// Es un Map: la clave es el id del partido y el valor, su Pronostico.
//   { 1: Pronostico(2, 1), 2: Pronostico(3, 0), ... }
class PronosticosNotifier extends Notifier<Map<int, Pronostico>> {
  @override
  Map<int, Pronostico> build() {
    return {}; // al principio no hay ningún pronóstico
  }

  // Devuelve el pronóstico de un partido (o uno vacío si no hay)
  Pronostico _pronosticoDe(int idPartido) {
    return state[idPartido] ?? Pronostico();
  }

  // Cambia los goles del equipo local de un partido
  void cambiarGolesLocal(int idPartido, int? goles) {
    Pronostico actual = _pronosticoDe(idPartido);
    // Creamos un Map nuevo (como en el ejemplo de clase: state = [...state, ...])
    // para que Riverpod se entere del cambio y repinte
    state = {
      ...state,
      idPartido: Pronostico(
        golesLocal: goles,
        golesVisitante: actual.golesVisitante,
      ),
    };
  }

  // Cambia los goles del equipo visitante de un partido
  void cambiarGolesVisitante(int idPartido, int? goles) {
    Pronostico actual = _pronosticoDe(idPartido);
    state = {
      ...state,
      idPartido: Pronostico(
        golesLocal: actual.golesLocal,
        golesVisitante: goles,
      ),
    };
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, Map<int, Pronostico>>(
      PronosticosNotifier.new,
    );
