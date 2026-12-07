import 'package:flutter_riverpod/flutter_riverpod.dart';

// Guarda el alias del jugador. Empieza vacío ("") hasta que entra por la Bienvenida.
// Igual que GruposNotifier del ejemplo de clase, pero con un String en vez de una lista.
class AliasNotifier extends Notifier<String> {
  @override
  String build() {
    return ''; // valor inicial: sin alias
  }

  // Guarda el alias que se ha escrito en el formulario
  void guardarAlias(String alias) {
    state = alias.trim(); // trim() quita los espacios del principio y del final
  }

  // Borra el alias (por si queremos "salir" de la porra)
  void borrarAlias() {
    state = '';
  }
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(
  AliasNotifier.new,
);
