// Lo que apuesta el jugador para UN partido.
// null = todavía no ha escrito ese número
class Pronostico {
  int? golesLocal;
  int? golesVisitante;

  Pronostico({this.golesLocal, this.golesVisitante});

  // true si ya ha escrito los dos números
  bool get completo => golesLocal != null && golesVisitante != null;
}
