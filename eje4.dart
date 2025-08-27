// ejercicio4.dart
import 'dart:io'; // Librería para entrada/salida desde la consola

void main() {
  print('=== CONVERSOR DE UNIDADES ===');
  print('1. Temperatura (Celsius a Fahrenheit)');
  print('2. Distancia (Km a Millas)');
  print('3. Peso (Kg a Libras)');
  print('4. Almacenamiento (MB a GB)');
  print('Seleccione una opción:');

  // Leer la opción seleccionada por el usuario
  int opcion = int.parse(stdin.readLineSync()!);

  // Estructura switch para realizar la conversión elegida
  switch (opcion) {
    case 1:
      // Conversión de temperatura
      print('Ingrese grados Celsius:');
      double celsius = double.parse(stdin.readLineSync()!);
      double fahrenheit = (celsius * 9 / 5) + 32; // Fórmula de conversión
      print('$celsius°C = ${fahrenheit.toStringAsFixed(1)}°F');
      break;

    case 2:
      // Conversión de distancia
      print('Ingrese kilómetros:');
      double km = double.parse(stdin.readLineSync()!);
      double millas = km * 0.621371; // 1 km = 0.621371 millas
      print('$km km = ${millas.toStringAsFixed(2)} millas');
      break;

    case 3:
      // Conversión de peso
      print('Ingrese kilogramos:');
      double kg = double.parse(stdin.readLineSync()!);
      double libras = kg * 2.20462; // 1 kg = 2.20462 libras
      print('$kg kg = ${libras.toStringAsFixed(2)} libras');
      break;

    case 4:
      // Conversión de almacenamiento digital
      print('Ingrese megabytes (MB):');
      double mb = double.parse(stdin.readLineSync()!);
      double gb = mb / 1024; // 1 GB = 1024 MB
      print('$mb MB = ${gb.toStringAsFixed(2)} GB');
      break;

    default:
      // Si la opción no es válida
      print('Opción no válida');
  }
}
