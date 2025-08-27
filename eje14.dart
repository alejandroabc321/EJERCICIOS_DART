// ejercicio14.dart

// Clase que representa a un cliente
class Cliente {
  String nombre;
  String direccion;
  String telefono;

  Cliente(this.nombre, this.direccion, this.telefono);
}

// Clase que representa un producto disponible para el pedido
class Producto {
  String nombre;
  double precio;

  Producto(this.nombre, this.precio);
}

// Clase que representa un pedido a domicilio
class Pedido {
  Cliente cliente;
  List<Producto> productos;
  double costoDomicilio;

  Pedido(this.cliente, this.productos, this.costoDomicilio);

  // Calcula el total de los productos
  double get totalProductos {
    return productos.map((p) => p.precio).reduce((a, b) => a + b);
  }

  // Total del pedido (productos + domicilio)
  double get total => totalProductos + costoDomicilio;

  // Muestra la información completa del pedido
  void mostrarInfo() {
    print('Cliente: ${cliente.nombre}');
    print('Dirección: ${cliente.direccion}');
    print('Teléfono: ${cliente.telefono}');
    print('Productos:');
    for (var producto in productos) {
      print('  - ${producto.nombre}: \$${producto.precio.toStringAsFixed(2)}');
    }
    print('Costo domicilio: \$${costoDomicilio.toStringAsFixed(2)}');
    print('TOTAL: \$${total.toStringAsFixed(2)}');
  }
}

void main() {
  // Crear cliente
  Cliente cliente = Cliente('Juan Pérez', 'Calle 123 #45-67', '1234567890');

  // Crear lista de productos seleccionados
  List<Producto> productos = [
    Producto('Pizza', 25.0),
    Producto('Refresco', 5.0),
    Producto('Postre', 8.0),
  ];

  // Crear pedido
  Pedido pedido = Pedido(cliente, productos, 3.0);

  // Mostrar la información del pedido
  print('=== PEDIDO A DOMICILIO ===');
  pedido.mostrarInfo();

  // Calcular un tiempo estimado de entrega (entre 30 y 60 min)
  int tiempoEntrega = 30 + (DateTime.now().minute % 30);
  print('Tiempo estimado de entrega: $tiempoEntrega minutos');
}
