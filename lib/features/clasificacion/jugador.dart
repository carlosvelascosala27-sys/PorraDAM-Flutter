import 'package:flutter/material.dart';

// Una persona de la clasificación
class Jugador {
  String nombre;
  String iniciales;
  int puntos;
  Color color; // color del círculo con las iniciales
  bool esYo; // true en tu fila (se pinta en verde)

  Jugador({
    required this.nombre,
    required this.iniciales,
    required this.puntos,
    required this.color,
    this.esYo = false,
  });
}

// Tus compañeros de clase (puntos de toda la temporada)
List<Jugador> companeros = [
  Jugador(
    nombre: 'Carlos.V',
    iniciales: 'CV',
    puntos: 45,
    color: Color(0xFFE57373),
  ),
  Jugador(
    nombre: 'Anass.B',
    iniciales: 'AB',
    puntos: 41,
    color: Color(0xFF64B5F6),
  ),
  Jugador(
    nombre: 'Javi_Turras',
    iniciales: 'JT',
    puntos: 40,
    color: Color(0xFFBA68C8),
  ),
  Jugador(
    nombre: 'Gonzalo.B',
    iniciales: 'GB',
    puntos: 35,
    color: Color(0xFFFFB74D),
  ),
  Jugador(
    nombre: 'Hila_sanchez',
    iniciales: 'HS',
    puntos: 33,
    color: Color(0xFF9575CD),
  ),
  Jugador(
    nombre: 'Javier.M',
    iniciales: 'JM',
    puntos: 30,
    color: Color(0xFF4DD0E1),
  ),
  Jugador(
    nombre: 'Javier.F',
    iniciales: 'JF',
    puntos: 27,
    color: Color(0xFF81C784),
  ),
  Jugador(
    nombre: 'Fran.P',
    iniciales: 'FP',
    puntos: 26,
    color: Color(0xFFF06292),
  ),
  Jugador(
    nombre: 'Josep.M',
    iniciales: 'JM',
    puntos: 19,
    color: Color(0xFFFF8A65),
  ),
];
