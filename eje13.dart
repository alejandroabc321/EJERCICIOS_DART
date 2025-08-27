// ejercicio13.dart

// Clase que representa un producto de la tienda
class Producto {
  String nombre;
  double precio;
  String categoria;
  bool disponible;

  // Constructor
  Producto(this.nombre, this.precio, this.categoria, this.disponible);
}

void main() {
  // Lista de productos disponibles en la tienda
  List<Producto> productos = [
    Producto('Laptop', 1200.0, 'tecnologia', true),
    Producto('Mouse', 25.0, 'tecnologia', true),
    Producto('Camisa', 35.0, 'ropa', true),
    Producto('Zapatos', 80.0, 'ropa', false),
  ];

  // Carrito de compras (inicia vacío)
  List<Producto> carrito = [];

  // Simulación: agregar productos al carrito
  carrito.add(productos[0]); // Laptop
  carrito.add(productos[1]); // Mouse
  carrito.add(productos[2]); // Camisa

  // Calcular subtotal
  double subtotal = 0;
  for (var producto in carrito) {
    subtotal += producto.precio;
  }

  // Descuento del 10% si el subtotal supera 100
  double descuento = subtotal > 100 ? subtotal * 0.1 : 0;

  // Impuestos: 19% IVA
  double impuestos = subtotal * 0.19;

  // Total final
  double total = subtotal - descuento + impuestos;

  // Mostrar factura
  print('=== CARRITO DE COMPRAS ===');
  for (var producto in carrito) {
    print('${producto.nombre}: \$${producto.precio.toStringAsFixed(2)}');
  }

  print('\nSubtotal: \$${subtotal.toStringAsFixed(2)}');
  print('Descuento: \$${descuento.toStringAsFixed(2)}');
  print('Impuestos (19%): \$${impuestos.toStringAsFixed(2)}');
  print('TOTAL: \$${total.toStringAsFixed(2)}');
}
