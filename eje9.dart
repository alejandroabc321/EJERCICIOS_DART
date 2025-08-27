// ejercicio9.dart

// Clase que representa un servicio
class Servicio {
  String nombre; // Nombre del servicio (ej. Restaurante A)
  String tipo; // Tipo de servicio (ej. restaurante, farmacia, cajero)
  String direccion; // Dirección del servicio
  double calificacion; // Calificación promedio (ej. 4.5 estrellas)

  // Constructor de la clase
  Servicio(this.nombre, this.tipo, this.direccion, this.calificacion);
}

void main() {
  // Lista de servicios disponibles
  List<Servicio> servicios = [
    Servicio('Restaurante A', 'restaurante', 'Calle 1 #123', 4.5),
    Servicio('Farmacia B', 'farmacia', 'Calle 2 #456', 4.2),
    Servicio('Cajero C', 'cajero', 'Calle 3 #789', 3.8),
    Servicio('Restaurante D', 'restaurante', 'Calle 4 #101', 4.8),
    Servicio('Farmacia E', 'farmacia', 'Calle 5 #112', 4.0),
  ];

  print('=== SERVICIOS DISPONIBLES ===');

  // Tipo de servicio que se quiere buscar
  String tipoBuscado = 'restaurante';
  print('\nMejores $tipoBuscado:');

  // Filtrar los servicios que sean del tipo buscado
  var serviciosFiltrados =
      servicios.where((s) => s.tipo == tipoBuscado).toList()
        ..sort((a, b) => b.calificacion.compareTo(a.calificacion));
  // Nota: `..sort` ordena la lista de mayor a menor calificación

  // Mostrar los servicios filtrados y ordenados
  for (var servicio in serviciosFiltrados) {
    print('${servicio.nombre} - ${servicio.calificacion} ⭐');
    print('Dirección: ${servicio.direccion}');
    print('---');
  }
}
