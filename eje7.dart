// ejercicio7.dart
void main() {
  // Lista de gastos, cada gasto es un Map con:
  // - categoria: tipo de gasto (comida, transporte, etc.)
  // - monto: valor en dinero
  // - fecha: día en que se realizó el gasto
  List<Map<String, dynamic>> gastos = [];

  // Agregar algunos gastos de ejemplo a la lista
  gastos.add({'categoria': 'comida', 'monto': 25.0, 'fecha': '2024-01-15'});
  gastos.add({'categoria': 'transporte', 'monto': 10.0, 'fecha': '2024-01-15'});
  gastos.add({'categoria': 'comida', 'monto': 15.0, 'fecha': '2024-01-16'});
  gastos.add({
    'categoria': 'entretenimiento',
    'monto': 50.0,
    'fecha': '2024-01-17',
  });

  // Mapa para acumular los totales de cada categoría
  Map<String, double> totalPorCategoria = {};
  // Variable para acumular el total general de todos los gastos
  double totalGeneral = 0;

  // Recorrer la lista de gastos y acumular montos
  for (var gasto in gastos) {
    String categoria = gasto['categoria'];
    double monto = gasto['monto'];

    // Sumar el monto al total de su categoría correspondiente
    totalPorCategoria[categoria] = (totalPorCategoria[categoria] ?? 0) + monto;

    // Sumar al total general
    totalGeneral += monto;
  }

  // Mostrar los resultados
  print('=== GASTOS DEL MES ===');
  // Recorre todas las categorías y muestra el total gastado en cada una
  for (var categoria in totalPorCategoria.keys) {
    print('$categoria: \$${totalPorCategoria[categoria]!.toStringAsFixed(2)}');
  }

  // Mostrar el gasto total del mes
  print('Total general: \$${totalGeneral.toStringAsFixed(2)}');
}
