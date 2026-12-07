import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:porra_dam/features/jornada/data/cargar_partidos.dart';
import 'package:porra_dam/features/jornada/data/partido.dart';
import 'package:porra_dam/features/jornada/data/pronostico.dart';
import 'package:porra_dam/features/jornada/providers/pronosticos_provider.dart';

// ConsumerStatefulWidget: necesitamos State para guardar el Future
// (si no, se volvería a leer el JSON cada vez que se repinta la pantalla)
class JornadaScreen extends ConsumerStatefulWidget {
  const JornadaScreen({super.key});

  @override
  ConsumerState<JornadaScreen> createState() => _JornadaScreenState();
}

class _JornadaScreenState extends ConsumerState<JornadaScreen> {
  // El "futuro" con la lista de partidos. Se pide UNA vez, en initState
  late Future<List<Partido>> _partidos;

  @override
  void initState() {
    super.initState();
    _partidos = cargarPartidos();
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos los pronósticos: si cambian, la pantalla se repinta
    Map<int, Pronostico> pronosticos = ref.watch(pronosticosProvider);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Capa 1: foto del estadio de fondo
        Image.asset('assets/images/fondo_pantalla_hd.webp', fit: BoxFit.cover),

        // Capa 2: velo negro semitransparente para que se lea bien
        Container(color: const Color(0x99000000)),

        // Capa 3: el contenido
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Títulos en blanco
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jornada 1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Tu porra para esta jornada',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.white, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'Se cierra el: Sáb 12 oct · 16:00',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // La lista de partidos (ocupa el hueco que sobra)
            Expanded(
              // FutureBuilder: espera a que termine el Future y pinta según cómo vaya
              child: FutureBuilder<List<Partido>>(
                future: _partidos,
                builder: (context, snapshot) {
                  // 1. Todavía cargando: ruedecita
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }
                  // 2. Ha fallado al leer el JSON
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'No se han podido cargar los partidos',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }
                  // 3. Ya tenemos los partidos
                  List<Partido> partidos = snapshot.data!;

                  // ListView.builder: crea las tarjetas una a una, según hacen falta
                  return ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: partidos.length,
                    itemBuilder: (context, index) {
                      Partido partido = partidos[index];
                      Pronostico pronostico =
                          pronosticos[partido.id] ?? Pronostico();
                      return _tarjetaPartido(partido, pronostico);
                    },
                  );
                },
              ),
            ),

            // Botón blanco con letras negras
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ElevatedButton(
                onPressed: () {
                  // Los pronósticos ya se guardan al escribir; aquí solo avisamos
                  int completos = pronosticos.values
                      .where((p) => p.completo)
                      .length;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Has rellenado $completos pronósticos'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  minimumSize: const Size.fromHeight(52),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Guardar pronósticos',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 70),
          ],
        ),
      ],
    );
  }

  // Tarjeta blanca de un partido, con un campo para escribir los goles de cada equipo
  Widget _tarjetaPartido(Partido partido, Pronostico pronostico) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _filaEquipo(
            partido.local,
            partido.escudoLocal,
            pronostico.golesLocal,
            // Cuando escribes, se guarda en el provider
            (goles) => ref
                .read(pronosticosProvider.notifier)
                .cambiarGolesLocal(partido.id, goles),
          ),
          const SizedBox(height: 10),
          _filaEquipo(
            partido.visitante,
            partido.escudoVisitante,
            pronostico.golesVisitante,
            (goles) => ref
                .read(pronosticosProvider.notifier)
                .cambiarGolesVisitante(partido.id, goles),
          ),
        ],
      ),
    );
  }

  // Una fila: escudo, nombre y la cajita para escribir los goles
  Widget _filaEquipo(
    String nombre,
    String escudo,
    int? goles,
    void Function(int?) alCambiar,
  ) {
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
        // Cajita donde el jugador escribe los goles
        SizedBox(
          width: 56,
          child: TextFormField(
            // Si ya había escrito algo, lo enseñamos al volver a la pestaña
            initialValue: goles == null ? '' : goles.toString(),
            keyboardType: TextInputType.number, // teclado de números
            inputFormatters: [
              FilteringTextInputFormatter
                  .digitsOnly, // solo deja escribir números
              LengthLimitingTextInputFormatter(2), // como mucho 2 cifras
            ],
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            decoration: const InputDecoration(
              hintText: '-',
              isDense: true,
              border: OutlineInputBorder(),
            ),
            // int.tryParse: convierte el texto en número (o null si está vacío)
            onChanged: (texto) => alCambiar(int.tryParse(texto)),
          ),
        ),
      ],
    );
  }
}
