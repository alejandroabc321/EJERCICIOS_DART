// ejercicio6.dart
import 'dart:io'; // Para leer datos desde la consola

// Clase Transporte que representa un medio de transporte
class Transporte {
  String tipo; // Nombre del transporte (Bus, Metro, Taxi, etc.)
  double tarifaBase; // Costo fijo inicial del viaje
  double tarifaPorKm; // Costo adicional por cada kilómetro recorrido

  // Constructor de la clase
  Transporte(this.tipo, this.tarifaBase, this.tarifaPorKm);

  // Método que calcula el costo de un viaje según la distancia
  double calcularCosto(double distancia) {
    return tarifaBase + (distancia * tarifaPorKm);
  }
}

void main() {
  // Lista de medios de transporte con su respectiva tarifa base y por kilómetro
  List<Transporte> transportes = [
    Transporte('Bus', 1.0, 0.5), // Tarifa base: 1.0, por km: 0.5
    Transporte('Metro', 1.5, 0.3), // Tarifa base: 1.5, por km: 0.3
    Transporte('Taxi', 3.0, 1.2), // Tarifa base: 3.0, por km: 1.2
    Transporte('App Móvil', 2.0, 0.8), // Tarifa base: 2.0, por km: 0.8
  ];

  // Solicitar al usuario la distancia a recorrer
  print('=== CALCULADORA DE TARIFA ===');
  print('Ingrese distancia en km:');
  double distancia = double.parse(stdin.readLineSync()!);

  // Mostrar los costos estimados para cada tipo de transporte
  print('\nCostos estimados:');
  for (var transporte in transportes) {
    double costo = transporte.calcularCosto(distancia);
    print('${transporte.tipo}: \$${costo.toStringAsFixed(2)}');
  }
}
