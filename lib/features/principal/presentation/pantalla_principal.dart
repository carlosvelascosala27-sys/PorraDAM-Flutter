import 'package:flutter/material.dart';

import 'dart:ui';

import 'package:go_router/go_router.dart';

// El "marco" de la app: el ÚNICO Scaffold, con la barra de abajo.
// go_router le pasa en "child" la pantalla que toca (Jornada, Resultados...)
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key, required this.child});

  final Widget child;

  // Las rutas de las pestañas, en el mismo orden que los botones de la barra
  static const List<String> _rutas = [
    '/jornada',
    '/resultados',
    '/clasificacion',
    '/perfil',
  ];

  @override
  Widget build(BuildContext context) {
    // Miramos en qué ruta estamos para marcar su pestaña en naranja
    String rutaActual = GoRouterState.of(context).uri.path;
    int indiceSeleccionado = _rutas.indexOf(rutaActual);
    if (indiceSeleccionado == -1) {
      indiceSeleccionado = 0;
    }

    return Scaffold(
      // El contenido pasa por detrás de la barra de abajo, para que se vea el blur
      extendBody: true,
      body: child,
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          // Desenfoque de lo que hay detrás de la barra
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: BottomNavigationBar(
            currentIndex: indiceSeleccionado,
            // Al pulsar una pestaña, go_router cambia a su ruta
            onTap: (index) => context.go(_rutas[index]),
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(
              0x26FFFFFF,
            ), // blanco casi transparente
            elevation: 0,
            selectedItemColor: const Color(0xFFFF8C32), // naranja
            unselectedItemColor: Colors.orange,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month),
                label: 'Jornada',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.sports_soccer),
                label: 'Resultados',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.leaderboard),
                label: 'Clasificación',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
