// ejercicio2.dart
void main() {
  // Lista de contactos. Cada contacto se almacena como un Map con tres claves: nombre, telefono y email
  List<Map<String, String>> contactos = [
    {
      'nombre': 'Juan Pérez',
      'telefono': '1234567890',
      'email': 'juan@email.com',
    },
    {
      'nombre': 'María García',
      'telefono': '0987654321',
      'email': 'maria@email.com',
    },
    {
      'nombre': 'Carlos López',
      'telefono': '5551234567',
      'email': 'carlos@email.com',
    },
    {
      'nombre': 'Ana Rodríguez',
      'telefono': '7778889999',
      'email': 'ana@email.com',
    },
    {
      'nombre': 'Pedro Martínez',
      'telefono': '1112223333',
      'email': 'pedro@email.com',
    },
  ];

  // Mostrar todos los contactos
  print('=== LISTA DE CONTACTOS ===');
  for (var contacto in contactos) {
    print('Nombre: ${contacto['nombre']}'); // Muestra nombre
    print('Teléfono: ${contacto['telefono']}'); // Muestra teléfono
    print('Email: ${contacto['email']}'); // Muestra email
    print('---'); // Separador visual
  }

  // Mostrar total de contactos
  print('Total de contactos: ${contactos.length}');

  // Ejemplo de búsqueda de contacto por nombre
  print('\nBuscar contacto por nombre:');
  String nombreBuscado = 'María García'; // Nombre que queremos buscar

  // Busca el primer contacto cuyo campo 'nombre' coincida con nombreBuscado
  // Si no lo encuentra, devuelve un Map con valores "No encontrado"
  var contactoEncontrado = contactos.firstWhere(
    (contacto) => contacto['nombre'] == nombreBuscado,
    orElse: () => {'nombre': 'No encontrado', 'telefono': '', 'email': ''},
  );

  // Muestra el resultado de la búsqueda
  print('Contacto encontrado: ${contactoEncontrado['nombre']}');
}
