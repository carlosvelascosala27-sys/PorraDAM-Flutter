import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:porra_dam/features/jornada/data/partido.dart';

// Lee assets/data/partidos.json y devuelve la lista de partidos.
// Es "async" y devuelve un Future porque leer un archivo tarda un poquito:
// la app no se queda congelada mientras tanto.
Future<List<Partido>> cargarPartidos() async {
  // 1. Leemos el archivo entero como texto
  String texto = await rootBundle.loadString('assets/data/partidos.json');

  // 2. jsonDecode convierte el texto en una lista de mapas
  List<dynamic> lista = jsonDecode(texto);

  // 3. Cada mapa lo convertimos en un Partido con fromJson
  return lista.map((json) => Partido.fromJson(json)).toList();
}
