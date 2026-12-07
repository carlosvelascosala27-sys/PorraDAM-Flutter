# Porra DAM ⚽ · Flutter

App para hacer una porra de los partidos de liga entre la clase.
Cada jornada, cada persona pronostica el resultado de los partidos; cuando se juegan,
la app compara los pronósticos con los resultados reales, reparte puntos y ordena una clasificación.
No hay dinero de por medio: solo puntos.

Microproyecto transversal del módulo **Sistemas de Gestión Empresarial** · 2º DAM · curso 2026-2027.

## Pantallas

| Pantalla | Qué muestra |
|---|---|
| Bienvenida | Alias del jugador y código del grupo para entrar en la porra |
| Jornada | Los partidos de la jornada (leídos de un JSON) y un campo para escribir tu pronóstico de cada equipo |
| Resultados | Resultados oficiales frente a tu pronóstico, con los puntos de cada partido |
| Clasificación | Ranking de toda la clase, con tu posición resaltada |
| Perfil | Tus datos en la porra |

## Reglas del juego

- Resultado exacto: **8 puntos**.
- Si no es exacto: **+2** por acertar el 1X2 (quién gana o si es empate) y **+2** por cada equipo cuyos goles se acierten.

## Estructura del proyecto

Organizado por funcionalidades (*feature-first*): cada pantalla tiene su carpeta,
y dentro se separa en `data` (modelos y lectura de datos), `providers` (estado con Riverpod)
y `presentation` (lo que se ve).

```
lib/
├── main.dart                 # ProviderScope + MaterialApp.router
├── app/
│   └── router.dart           # go_router: rutas, ShellRoute y redirect
└── features/
    ├── bienvenida/
    │   ├── providers/        # aliasProvider
    │   └── presentation/     # Form con validación del alias
    ├── principal/
    │   └── presentation/     # Único Scaffold con la barra inferior (ShellRoute)
    ├── jornada/
    │   ├── data/             # Partido (fromJson), Pronostico, cargarPartidos()
    │   ├── providers/        # pronosticosProvider
    │   └── presentation/     # FutureBuilder + ListView.builder
    ├── resultados/
    │   ├── data/             # función puntosDe()
    │   ├── providers/        # puntosTotalesProvider
    │   └── presentation/
    ├── clasificacion/
    │   ├── data/             # Jugador y lista de compañeros
    │   └── presentation/
    └── perfil/
        └── presentation/
assets/
├── data/                     # partidos.json
├── fonts/
└── images/                   # fondo y escudos de los equipos
```

## Navegación

- **go_router** con un `ShellRoute`: las 4 pestañas comparten un único `Scaffold` con la barra de abajo.
- La **Bienvenida** queda fuera del Shell.
- **redirect**: sin alias no se puede entrar en la app; con alias, la Bienvenida te manda a la Jornada.

## Tecnologías

- Flutter y Dart
- Material Design
- flutter_riverpod (`NotifierProvider`, `FutureProvider`)
- go_router
