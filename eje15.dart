// ejercicio15.dart

// Clase que representa un usuario en una aplicación móvil
class UsuarioMovil {
  String nombre;
  String biografia;
  int seguidores;
  int publicaciones;
  DateTime fechaRegistro;

  UsuarioMovil(
    this.nombre,
    this.biografia,
    this.seguidores,
    this.publicaciones,
    this.fechaRegistro,
  );

  // Método para actualizar la biografía del perfil
  void actualizarPerfil(String nuevaBiografia) {
    biografia = nuevaBiografia;
    print('Perfil actualizado correctamente');
  }

  // Método para incrementar los seguidores
  void incrementarSeguidores() {
    seguidores++;
  }

  // Método para generar estadísticas del usuario
  void generarEstadisticas() {
    print('=== ESTADÍSTICAS DE USUARIO ===');
    print('Nombre: $nombre');
    print('Biografía: $biografia');
    print('Seguidores: $seguidores');
    print('Publicaciones: $publicaciones');

    DateTime ahora = DateTime.now();
    int diasRegistrado = ahora.difference(fechaRegistro).inDays;

    print('Días registrado: $diasRegistrado días');

    // Evita división por cero si alguien recién se registró
    double publicacionesPorDia = diasRegistrado > 0
        ? publicaciones / diasRegistrado
        : publicaciones.toDouble();

    print('Publicaciones por día: ${publicacionesPorDia.toStringAsFixed(1)}');
  }
}

void main() {
  // Crear un usuario de prueba
  UsuarioMovil usuario = UsuarioMovil(
    'Ana García',
    'Amante de la tecnología y la programación',
    150,
    45,
    DateTime(2024, 1, 1),
  );

  // Mostrar estadísticas iniciales
  usuario.generarEstadisticas();

  // Simular interacciones
  usuario.incrementarSeguidores();
  usuario.actualizarPerfil('Desarrolladora Flutter y amante de los gatos');

  print('\nDespués de las actualizaciones:');
  usuario.generarEstadisticas();
}
