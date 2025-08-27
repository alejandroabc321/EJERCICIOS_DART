// ejercicio8.dart

// Clase que representa a un estudiante
class Estudiante {
  String nombre; // Nombre del estudiante
  String id; // Identificador único
  List<double> calificaciones; // Lista de calificaciones del estudiante

  // Constructor de la clase
  Estudiante(this.nombre, this.id, this.calificaciones);

  // Método para calcular el promedio de las calificaciones
  double calcularPromedio() {
    if (calificaciones.isEmpty) return 0; // Si no tiene calificaciones
    return calificaciones.reduce((a, b) => a + b) / calificaciones.length;
  }

  // Método que indica si aprobó (promedio >= 3.0)
  bool aprobo() {
    return calcularPromedio() >= 3.0;
  }

  // Método que imprime un reporte del estudiante
  void generarReporte() {
    print('Estudiante: $nombre');
    print('ID: $id');
    print('Calificaciones: $calificaciones');
    print('Promedio: ${calcularPromedio().toStringAsFixed(1)}');
    print('Estado: ${aprobo() ? "Aprobado" : "Reprobado"}');
    print('---');
  }
}

void main() {
  // Lista de estudiantes con sus calificaciones
  List<Estudiante> estudiantes = [
    Estudiante('Juan', '001', [3.5, 4.0, 3.8]),
    Estudiante('María', '002', [2.5, 3.0, 2.8]),
    Estudiante('Carlos', '003', [4.0, 4.5, 4.2]),
  ];

  print('=== REPORTE DE CALIFICACIONES ===');
  // Generar reporte individual de cada estudiante
  for (var estudiante in estudiantes) {
    estudiante.generarReporte();
  }

  // Calcular estadísticas del grupo
  double promedioGrupo =
      estudiantes.map((e) => e.calcularPromedio()).reduce((a, b) => a + b) /
      estudiantes.length;

  int aprobados = estudiantes.where((e) => e.aprobo()).length;

  // Mostrar estadísticas generales
  print('Estadísticas del grupo:');
  print('Promedio grupal: ${promedioGrupo.toStringAsFixed(1)}');
  print('Estudiantes aprobados: $aprobados/${estudiantes.length}');
}
