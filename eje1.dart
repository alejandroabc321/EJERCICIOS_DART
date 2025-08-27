// ejercicio1.dart
import 'dart:io'; // Librería para entrada/salida (permite leer desde la consola)

void main() {
  print('Calculadora de Datos Móviles'); // Mensaje inicial

  double totalConsumo = 0; // Variable acumuladora del consumo semanal
  for (int i = 1; i <= 7; i++) {
    // Bucle que pide datos de 7 días (una semana)
    print('Ingrese datos consumidos el día $i (MB):');
    double consumo = double.parse(
      stdin.readLineSync()!,
    ); // Lee el consumo del día ingresado por el usuario y lo convierte a double
    totalConsumo += consumo; // Suma el consumo al total
  }

  // Cálculo del promedio diario
  double promedioDiario = totalConsumo / 7;

  // Límite del plan de datos mensual: 2000 MB (equivalente a 2GB)
  double planMensual = 2000;

  // Estimación del consumo en un mes de 30 días en base al promedio diario
  double consumoMensualEstimado = promedioDiario * 30;

  // Estimación de cuántos días duraría el plan con el ritmo de consumo actual
  double diasRestantes = planMensual / promedioDiario;

  // Mostrar resultados al usuario
  print('\nResultados:');
  print(
    'Consumo semanal: ${totalConsumo.toStringAsFixed(2)} MB',
  ); // Total de MB consumidos en 7 días
  print(
    'Promedio diario: ${promedioDiario.toStringAsFixed(2)} MB',
  ); // Promedio diario
  print(
    'Consumo mensual estimado: ${consumoMensualEstimado.toStringAsFixed(2)} MB', // Estimación para 30 días
  );
  print(
    '¿Excede el plan de 2GB? ${consumoMensualEstimado > planMensual ? "Sí" : "No"}', // Indica si superará el límite
  );
  print(
    'Días restantes con este consumo: ${diasRestantes.toStringAsFixed(1)} días', // Estimación de cuántos días duraría el plan
  );
}
