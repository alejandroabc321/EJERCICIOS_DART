// ejercicio12.dart

// Clase que representa una actividad física
class Actividad {
  String tipo; // Tipo de actividad (caminar, correr, bicicleta, etc.)
  int duracion; // Duración en minutos
  double caloriasPorMinuto; // Calorías quemadas por minuto
  double distancia; // Distancia recorrida en km

  // Constructor
  Actividad(this.tipo, this.duracion, this.caloriasPorMinuto, this.distancia);

  // Getter para calcular las calorías quemadas de la actividad
  double get caloriasQuemadas => duracion * caloriasPorMinuto;
}

void main() {
  // Lista con las actividades realizadas durante la semana
  List<Actividad> actividadesSemana = [
    Actividad('caminar', 30, 4.0, 2.0),
    Actividad('correr', 20, 10.0, 3.0),
    Actividad('bicicleta', 45, 8.0, 15.0),
    Actividad('caminar', 40, 4.0, 3.0),
  ];

  double totalCalorias = 0;
  double totalDistancia = 0;
  int totalMinutos = 0;

  // Recorrer todas las actividades para acumular estadísticas
  for (var actividad in actividadesSemana) {
    totalCalorias += actividad.caloriasQuemadas;
    totalDistancia += actividad.distancia;
    totalMinutos += actividad.duracion;
  }

  // Mostrar estadísticas semanales
  print('=== ESTADÍSTICAS SEMANALES ===');
  print('Total calorías quemadas: ${totalCalorias.toStringAsFixed(0)}');
  print('Total distancia recorrida: ${totalDistancia.toStringAsFixed(1)} km');
  print('Total tiempo activo: $totalMinutos minutos');

  // Verificar si se cumplen los objetivos semanales
  bool cumpleCalorias = totalCalorias >= 2000;
  bool cumpleDistancia = totalDistancia >= 20;
  bool cumpleTiempo = totalMinutos >= 150;

  print('\nCumplimiento de objetivos:');
  print('Calorías (2000): ${cumpleCalorias ? "✅" : "❌"}');
  print('Distancia (20km): ${cumpleDistancia ? "✅" : "❌"}');
  print('Tiempo (150min): ${cumpleTiempo ? "✅" : "❌"}');
}
