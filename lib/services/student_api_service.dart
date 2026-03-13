import 'dart:convert'; 
import 'package:http/http.dart' as http;
import '../models/student.dart';

class StudentApiService {
  // Endpoint de la API mock local (json-server)
  static const String _baseUrl = 'http://10.0.2.2:3000';

  /// Obtiene la lista de estudiantes desde la API.
  /// Retorna un [Future<List<Student>>].
  Future<List<Student>> fetchStudents() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/students'),
        headers: {'Content-Type': 'application/json'},
      );

      // ✔ Verifica si la respuesta HTTP fue exitosa.
      // Se usa un rango (200–299) porque HTTP tiene varios códigos de éxito.
      // Esto evita errores si el servidor responde con otro código válido.
      if (response.statusCode >= 200 && response.statusCode < 300) {
      ///En el protocolo HTTP, el código 200 OK significa que la petición fue exitosa. El docente invirtió intencionalmente la condición utilizando el operador de desigualdad (!=).
     //Al dejarlo así, tu aplicación intentaría parsear el JSON solo cuando la API falla y paradójicamente, 
     //lanzaría una excepción (crash) cuando la API responde correctamente.

        // Convierte la respuesta JSON en una lista dinámica
        final List<dynamic> jsonList = jsonDecode(response.body);

        // Convierte cada objeto JSON en un modelo Student
        return jsonList.map((json) => Student.fromJson(json)).toList();

      } else {
        throw Exception(
          'Error al cargar estudiantes. Código: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Fallo de conexión: $e');
    }
  }

  /// Simula el endpoint base para verificar conectividad.
  Future<bool> checkConnection() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}