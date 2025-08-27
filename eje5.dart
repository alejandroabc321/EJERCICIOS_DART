// ejercicio5.dart
import 'dart:io'; // Librería para leer datos desde la consola

void main() {
  print('=== REGISTRO DE USUARIO ===');

  // Solicitar datos al usuario
  print('Ingrese nombre de usuario:');
  String usuario = stdin.readLineSync()!;

  print('Ingrese contraseña (mínimo 8 caracteres):');
  String contrasena = stdin.readLineSync()!;

  print('Ingrese email:');
  String email = stdin.readLineSync()!;

  print('Ingrese edad:');
  int edad = int.parse(stdin.readLineSync()!);

  print('Ingrese número de teléfono (10 dígitos):');
  String telefono = stdin.readLineSync()!;

  // Variables para validación
  bool valido = true; // Marca si el registro es válido o no
  String mensajesError = ''; // Acumula los mensajes de error

  // Validación de contraseña
  if (contrasena.length < 8) {
    valido = false;
    mensajesError += '• La contraseña debe tener mínimo 8 caracteres\n';
  }

  // Validación de email básico (contenga "@")
  if (!email.contains('@')) {
    valido = false;
    mensajesError += '• El email debe contener "@"\n';
  }

  // Validación de edad
  if (edad <= 13) {
    valido = false;
    mensajesError += '• La edad debe ser mayor de 13 años\n';
  }

  // Validación de número de teléfono (exactamente 10 dígitos)
  if (telefono.length != 10) {
    valido = false;
    mensajesError += '• El teléfono debe tener 10 dígitos\n';
  }

  // Resultado final
  if (valido) {
    // Registro exitoso
    print('\n¡Registro exitoso!');
    print('Usuario: $usuario');
    print('Email: $email');
    print('Edad: $edad');
    print('Teléfono: $telefono');
  } else {
    // Mostrar los errores detectados
    print('\nErrores en el registro:');
    print(mensajesError);
  }
}
