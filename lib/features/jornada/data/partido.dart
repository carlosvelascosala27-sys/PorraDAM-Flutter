// Modelo de un partido de la jornada.
// Los datos vienen del archivo assets/data/partidos.json
class Partido {
  int id;
  String local;
  String escudoLocal; // nombre de la imagen, p. ej. "escudo_betis.png"
  String visitante;
  String escudoVisitante;
  int? golesLocal; // null = el partido todavía no se ha jugado
  int? golesVisitante;

  Partido({
    required this.id,
    required this.local,
    required this.escudoLocal,
    required this.visitante,
    required this.escudoVisitante,
    this.golesLocal,
    this.golesVisitante,
  });

  // fromJson: crea un Partido a partir de un trozo del JSON.
  // json['local'] coge el valor que tiene la clave "local", y así con todo
  factory Partido.fromJson(Map<String, dynamic> json) {
    return Partido(
      id: json['id'],
      local: json['local'],
      escudoLocal: json['escudoLocal'],
      visitante: json['visitante'],
      escudoVisitante: json['escudoVisitante'],
      golesLocal: json['golesLocal'],
      golesVisitante: json['golesVisitante'],
    );
  }

  // true si el partido ya tiene resultado
  bool get jugado => golesLocal != null && golesVisitante != null;
}
