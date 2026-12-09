
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Dirección para el emulador de Android.
  static const String baseUrl =
      'http://10.0.2.2/crud_api/api.php';

  // MÉTODO PARA ENVIAR DATOS
  static Future<Map<String, dynamic>> enviar(
    String accion,
    Map<String, dynamic> datos,
  ) async {
    final respuesta = await http.post(
      Uri.parse('$baseUrl?accion=$accion'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(datos),
    );

    final resultado = jsonDecode(respuesta.body);

    if (resultado is! Map<String, dynamic>) {
      throw Exception('Respuesta inválida del servidor');
    }

    if (respuesta.statusCode >= 200 &&
        respuesta.statusCode < 300) {
      return resultado;
    }

    throw Exception(
      resultado['mensaje'] ?? 'Error de conexión',
    );
  }

  // LOGIN
  static Future<Map<String, dynamic>> login(
    String usuario,
    String contrasena,
  ) {
    return enviar('login', {
      'usuario': usuario,
      'contrasena': contrasena,
    });
  }

  // CREATE
  static Future<Map<String, dynamic>> crearUsuario(
    String usuario,
    String contrasena,
    String nombre,
  ) {
    return enviar('crear', {
      'usuario': usuario,
      'contrasena': contrasena,
      'nombre': nombre,
    });
  }

  // READ
  static Future<List<dynamic>> obtenerUsuarios() async {
    final respuesta = await http.get(
      Uri.parse('$baseUrl?accion=listar'),
    );

    final resultado = jsonDecode(respuesta.body);

    if (resultado is! Map<String, dynamic>) {
      throw Exception('Respuesta inválida del servidor');
    }

    if (respuesta.statusCode != 200 ||
        resultado['ok'] != true) {
      throw Exception('Error al consultar usuarios');
    }

    return resultado['usuarios'];
  }

  // UPDATE
  static Future<Map<String, dynamic>> actualizarUsuario(
    int id,
    String usuario,
    String nombre,
  ) {
    return enviar('actualizar', {
      'id': id,
      'usuario': usuario,
      'nombre': nombre,
    });
  }

  // DELETE
  static Future<Map<String, dynamic>> eliminarUsuario(int id) {
    return enviar('eliminar', {
      'id': id,
    });
  }
}
