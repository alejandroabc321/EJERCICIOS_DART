// ejercicio11.dart

// Clase que representa un evento con reservas
class Evento {
  String nombre; // Nombre del evento
  String fecha; // Fecha en formato YYYY-MM-DD
  String lugar; // Lugar donde se realizará
  double precio; // Precio de la entrada
  int capacidad; // Capacidad máxima de asistentes
  int reservas; // Reservas realizadas hasta el momento

  // Constructor
  Evento(
    this.nombre,
    this.fecha,
    this.lugar,
    this.precio,
    this.capacidad,
    this.reservas,
  );

  // Getter que calcula los lugares aún disponibles
  int get lugaresDisponibles => capacidad - reservas;

  // Método para hacer una reserva si hay disponibilidad
  bool hacerReserva() {
    if (lugaresDisponibles > 0) {
      reservas++;
      return true; // Reserva exitosa
    }
    return false; // No hay cupos disponibles
  }

  // Método para cancelar una reserva
  void cancelarReserva() {
    if (reservas > 0) reservas--;
  }

  // Método para mostrar la información del evento
  void mostrarInfo() {
    print('$nombre - $fecha');
    print('Lugar: $lugar');
    print('Precio: \$$precio');
    print('Lugares disponibles: $lugaresDisponibles/$capacidad');
    print('---');
  }
}

void main() {
  // Lista de eventos disponibles
  List<Evento> eventos = [
    Evento('Concierto A', '2024-02-15', 'Teatro Nacional', 50.0, 100, 75),
    Evento('Cine B', '2024-02-20', 'Centro Comercial', 12.0, 200, 150),
    Evento('Teatro C', '2024-02-25', 'Auditorio', 30.0, 50, 30),
  ];

  print('=== EVENTOS DISPONIBLES ===');
  for (var evento in eventos) {
    evento.mostrarInfo();
  }

  // Simular una reserva en el primer evento
  Evento eventoSeleccionado = eventos[0];
  bool reservaExitosa = eventoSeleccionado.hacerReserva();

  print(
    'Reserva en ${eventoSeleccionado.nombre}: '
    '${reservaExitosa ? "Exitosa" : "Fallida"}',
  );
  print('Nuevos lugares disponibles: ${eventoSeleccionado.lugaresDisponibles}');
}
