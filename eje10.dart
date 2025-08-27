// ejercicio10.dart
import 'dart:io'; // Para leer datos desde la consola

// Clase que representa un plan de datos móviles
class PlanDatos {
  String nombre; // Nombre del plan (ej. Básico, Intermedio, Avanzado)
  double gbIncluidos; // GB incluidos en el plan
  double costoMensual; // Costo mensual fijo del plan
  double costoGbAdicional; // Costo por cada GB adicional

  // Constructor
  PlanDatos(
    this.nombre,
    this.gbIncluidos,
    this.costoMensual,
    this.costoGbAdicional,
  );

  // Método que calcula el costo total según el consumo del usuario
  double calcularCosto(double consumo) {
    if (consumo <= gbIncluidos) {
      // Si el consumo está dentro de lo contratado, solo se paga el costo mensual
      return costoMensual;
    } else {
      // Si excede, se cobra el plan + los GB extra
      double gbExtra = consumo - gbIncluidos;
      return costoMensual + (gbExtra * costoGbAdicional);
    }
  }
}

void main() {
  // Lista de planes disponibles
  List<PlanDatos> planes = [
    PlanDatos('Básico', 5.0, 20.0, 5.0), // 5GB por $20, extra $5/GB
    PlanDatos('Intermedio', 10.0, 35.0, 3.0), // 10GB por $35, extra $3/GB
    PlanDatos('Avanzado', 20.0, 50.0, 2.0), // 20GB por $50, extra $2/GB
  ];

  // Solicitar consumo al usuario
  print('=== CALCULADORA DE PLAN DE DATOS ===');
  print('Ingrese su consumo promedio mensual (GB):');
  double consumo = double.parse(stdin.readLineSync()!);

  PlanDatos? mejorPlan; // Guardará el plan más económico
  double mejorCosto = double.infinity; // Valor muy alto para comparar

  // Mostrar comparativa de costos para cada plan
  print('\nComparativa de planes:');
  for (var plan in planes) {
    double costo = plan.calcularCosto(consumo);
    print('${plan.nombre}: \$${costo.toStringAsFixed(2)}');

    // Verificar si este plan es más barato que el actual mejor
    if (costo < mejorCosto) {
      mejorCosto = costo;
      mejorPlan = plan;
    }
  }

  // Mostrar recomendación final
  print('\nPlan recomendado: ${mejorPlan!.nombre}');
  print('Costo estimado: \$${mejorCosto.toStringAsFixed(2)}');
}
