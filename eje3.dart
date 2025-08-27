// ejercicio3.dart
import 'dart:io'; // Librería necesaria para leer datos desde la consola

void main() {
  print('Calculadora de Batería Móvil');

  // Solicita al usuario el porcentaje actual de batería
  print('Ingrese el porcentaje actual de batería:');
  double bateria = double.parse(stdin.readLineSync()!);

  // Solicita al usuario cuántas horas en promedio dura la batería con un 100%
  print('Ingrese las horas de uso promedio diario:');
  double horasUso = double.parse(stdin.readLineSync()!);

  // Pregunta si el modo de ahorro de energía está activado
  print('¿Activar modo ahorro de energía? (si/no):');
  String modoAhorro = stdin
      .readLineSync()!
      .toLowerCase(); // Convierte la respuesta a minúscula

  // Factor de ajuste según el modo de ahorro
  double factorAhorro = 1.0;
  if (modoAhorro == 'si') {
    factorAhorro = 1.5; // Si está activado, la batería dura un 50% más
  }

  // Cálculo de horas restantes:
  // (porcentaje de batería disponible) * (horas promedio de duración) * (factor de ahorro)
  double horasRestantes = (bateria / 100) * horasUso * factorAhorro;

  // Mostrar resultados
  print('\nResultados:');
  print('Horas restantes de uso: ${horasRestantes.toStringAsFixed(1)} horas');
  print('Modo ahorro: ${modoAhorro == 'si' ? "Activado" : "Desactivado"}');
}
