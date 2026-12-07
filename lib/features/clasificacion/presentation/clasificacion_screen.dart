import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/bienvenida/providers/alias_provider.dart';
import 'package:porra_dam/features/clasificacion/data/jugador.dart';
import 'package:porra_dam/features/resultados/providers/puntos_totales_provider.dart';

class ClasificacionScreen extends ConsumerWidget {
  const ClasificacionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String alias = ref.watch(aliasProvider);
    int misPuntos = ref.watch(puntosTotalesProvider).value ?? 0;

    // Tu fila: tu alias y los puntos totales de los partidos ya jugados
    Jugador yo = Jugador(
      nombre: alias,
      iniciales: _iniciales(alias),
      puntos: misPuntos,
      color: const Color(0xFF2E7D32),
      esYo: true,
    );

    // Juntamos compañeros + tú, y ordenamos de más a menos puntos
    List<Jugador> tabla = [...companeros, yo];
    tabla.sort((a, b) => b.puntos.compareTo(a.puntos));

    return Stack(
      fit: StackFit.expand,
      children: [
        // Capa 1: foto del estadio de fondo
        Image.asset('assets/images/fondo_pantalla_hd.webp', fit: BoxFit.cover),

        // Capa 2: velo negro semitransparente
        Container(color: const Color(0x99000000)),

        // Capa 3: el contenido
        ListView(
          padding: const EdgeInsets.all(12),
          children: [
            _cabecera(),
            const SizedBox(height: 28),
            _tabla(tabla),
            // Hueco para que la barra de abajo no tape la tabla
            const SizedBox(height: 70),
          ],
        ),
      ],
    );
  }

  // Título, subtítulo y el "desplegable" General (solo dibujo)
  Widget _cabecera() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Clasificación',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Puntos de toda la temporada',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            'General ▾',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Tarjeta blanca con toda la tabla dentro
  Widget _tabla(List<Jugador> tabla) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // Títulos de las columnas
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                SizedBox(
                  width: 38,
                  child: Text(
                    '#',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Participante',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                Text(
                  'Puntos',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0xFFEEEEEE), height: 1),

          // Una fila por cada jugador, ya ordenados por puntos
          for (int i = 0; i < tabla.length; i++)
            _fila(
              '${i + 1}',
              tabla[i].iniciales,
              tabla[i].nombre,
              '${tabla[i].puntos}',
              tabla[i].color,
              _colorMedalla(i),
              // Tu fila: fondo verde clarito
              tabla[i].esYo ? const Color(0xFFE8F5E9) : Colors.transparent,
            ),
        ],
      ),
    );
  }

  // Oro, plata y bronce para los 3 primeros; el resto sin medalla
  Color _colorMedalla(int indice) {
    if (indice == 0) return const Color(0xFFFFD54F);
    if (indice == 1) return const Color(0xFFCFD8DC);
    if (indice == 2) return const Color(0xFFFFAB91);
    return Colors.transparent;
  }

  // "Cristian" -> "CR". Si el alias está vacío, "?"
  String _iniciales(String alias) {
    if (alias.isEmpty) return '?';
    if (alias.length == 1) return alias.toUpperCase();
    return alias.substring(0, 2).toUpperCase();
  }

  // Una fila de la tabla: posición, avatar, nombre y puntos
  Widget _fila(
    String posicion,
    String iniciales,
    String nombre,
    String puntos,
    Color colorAvatar,
    Color colorMedalla,
    Color fondo,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Número de posición (con circulito de color si es medalla)
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colorMedalla,
              shape: BoxShape.circle,
            ),
            child: Text(
              posicion,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
          const SizedBox(width: 12),
          // Avatar: círculo de color con las iniciales
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colorAvatar,
              shape: BoxShape.circle,
            ),
            child: Text(
              iniciales,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(nombre, style: const TextStyle(fontSize: 15))),
          Text(
            puntos,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
