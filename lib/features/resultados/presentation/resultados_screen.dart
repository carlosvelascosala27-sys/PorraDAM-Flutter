import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/jornada/data/cargar_partidos.dart';
import 'package:porra_dam/features/jornada/data/partido.dart';
import 'package:porra_dam/features/jornada/data/pronostico.dart';
import 'package:porra_dam/features/jornada/providers/pronosticos_provider.dart';
import 'package:porra_dam/features/resultados/data/puntos.dart';
import 'package:porra_dam/features/resultados/providers/puntos_totales_provider.dart';

class ResultadosScreen extends ConsumerStatefulWidget {
  const ResultadosScreen({super.key});

  @override
  ConsumerState<ResultadosScreen> createState() => _ResultadosScreenState();
}

class _ResultadosScreenState extends ConsumerState<ResultadosScreen> {
  // Igual que en Jornada: el JSON se lee UNA vez
  late Future<List<Partido>> _partidos;

  @override
  void initState() {
    super.initState();
    _partidos = cargarPartidos();
  }

  @override
  Widget build(BuildContext context) {
    Map<int, Pronostico> pronosticos = ref.watch(pronosticosProvider);
    // .value es el número cuando ya está calculado; mientras tanto es null (ponemos 0)
    int total = ref.watch(puntosTotalesProvider).value ?? 0;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Capa 1: foto del estadio de fondo
        Image.asset('assets/images/fondo_pantalla_hd.webp', fit: BoxFit.cover),

        // Capa 2: velo negro semitransparente
        Container(color: const Color(0x99000000)),

        // Capa 3: el contenido
        FutureBuilder<List<Partido>>(
          future: _partidos,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            if (snapshot.hasError) {
              return const Center(
                child: Text(
                  'No se han podido cargar los resultados',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            // Solo los partidos que ya se han jugado
            List<Partido> jugados = snapshot.data!
                .where((p) => p.jugado)
                .toList();

            // La cabecera y el total van antes que los partidos,
            // por eso el itemCount es "partidos + 1"
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 82),
              itemCount: jugados.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    children: [
                      _cabecera(),
                      const SizedBox(height: 40),
                      _totalJornada(total),
                      const SizedBox(height: 12),
                    ],
                  );
                }
                Partido partido = jugados[index - 1];
                return _tarjetaResultado(partido, pronosticos[partido.id]);
              },
            );
          },
        ),
      ],
    );
  }

  // Título, subtítulo y el "desplegable" Jornada 1 (solo dibujo)
  Widget _cabecera() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resultados',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Resultados oficiales y puntos obtenidos',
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
            'Jornada 1 ▾',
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

  // Tarjeta blanca de un partido ya jugado
  Widget _tarjetaResultado(Partido partido, Pronostico? pronostico) {
    int puntos = puntosDe(partido, pronostico);
    // Verde si sacas puntos, rojo si sacas 0
    Color colorPuntos = puntos > 0
        ? const Color(0xFF2E7D32)
        : const Color(0xFFC62828);

    String porra = 'Sin pronóstico';
    if (pronostico != null && pronostico.completo) {
      porra =
          'Tu porra: ${pronostico.golesLocal} - ${pronostico.golesVisitante}';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          // Izquierda: los dos equipos con sus goles y la etiqueta de tu porra
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _filaEquipo(
                  partido.local,
                  partido.escudoLocal,
                  '${partido.golesLocal}',
                ),
                const SizedBox(height: 8),
                _filaEquipo(
                  partido.visitante,
                  partido.escudoVisitante,
                  '${partido.golesVisitante}',
                ),
                const SizedBox(height: 8),
                // Etiqueta verde "Tu porra: 2 - 1"
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x1F2E7D32),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    porra,
                    style: const TextStyle(
                      color: Color(0xFF2E7D32),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Derecha: cuadrado redondeado con los puntos
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colorPuntos.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '+$puntos',
              style: TextStyle(
                color: colorPuntos,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Una fila: escudo, nombre y goles
  Widget _filaEquipo(String nombre, String escudo, String goles) {
    return Row(
      children: [
        Image.asset('assets/images/$escudo', width: 30, height: 30),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            nombre,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          goles,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // Tarjeta final con el total de la jornada
  Widget _totalJornada(int total) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Color(0xFFF9A825)),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('Total jornada', style: TextStyle(fontSize: 15)),
          ),
          Text(
            '+$total pts',
            style: const TextStyle(
              color: Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
