import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:porra_dam/features/bienvenida/providers/alias_provider.dart';

// ConsumerStatefulWidget: es un StatefulWidget que además puede usar "ref"
// (hace falta State para guardar la "llave" del formulario)
class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  // La "llave" del Form: sirve para pedirle que valide y guarde sus campos
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Aquí se guarda lo que se escribe en el alias (lo rellena onSaved)
  String _alias = '';

  // Comprueba el alias. Devuelve el mensaje de error, o null si está bien
  String? _validarAlias(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Escribe tu alias';
    }
    if (valor.trim().length < 3) {
      return 'El alias debe tener al menos 3 letras';
    }
    return null; // null = todo correcto
  }

  void _entrar() {
    // validate() ejecuta el validator de cada campo y pinta los errores en rojo
    if (_formKey.currentState!.validate()) {
      // save() ejecuta el onSaved de cada campo (rellena _alias)
      _formKey.currentState!.save();
      // Guardamos el alias en el provider...
      ref.read(aliasProvider.notifier).guardarAlias(_alias);
      // ...y pasamos a la app. go (no push): así no se puede volver atrás
      context.go('/jornada');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo del estadio
          Image.asset(
            'assets/images/fondo_pantalla_hd.webp',
            fit: BoxFit.cover,
          ),

          // Degradado: transparente arriba, oscuro abajo
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),

          // Título, texto y tarjeta con el formulario, pegados abajo
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Porra DAM',
                  style: TextStyle(
                    fontFamily: 'boldonse',
                    fontSize: 44,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Pronostica los partidos de cada jornada y compite con tu clase. ¿Quién acertará más?',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                const SizedBox(height: 24),

                // Tarjeta blanca con el formulario
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  // Form: agrupa los campos para validarlos todos a la vez
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TU ALIAS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 6),
                        // TextFormField (no TextField): es el campo que sabe validarse
                        TextFormField(
                          decoration: const InputDecoration(
                            hintText: 'Escribe tu nombre o alias',
                            prefixIcon: Icon(Icons.person_outline),
                            border: OutlineInputBorder(),
                          ),
                          validator: _validarAlias,
                          onSaved: (valor) => _alias = valor ?? '',
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'CÓDIGO DEL GRUPO',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const TextField(
                          decoration: InputDecoration(
                            hintText: 'p. ej. 1A · DAM · 2026',
                            prefixIcon: Icon(Icons.groups_outlined),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(52),
                          ),
                          onPressed: _entrar,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Entrar en la porra'),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
