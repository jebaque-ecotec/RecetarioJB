import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/receta.dart';

// Error propio de la app: lleva un mensaje listo para mostrar al usuario.
class ApiException implements Exception {
  final String mensaje;

  const ApiException(this.mensaje);

  @override
  String toString() => mensaje;
}

// Aquí vive TODA la comunicación con la API. Las pantallas no usan http.
class RecetaService {
  static const String _host = 'www.themealdb.com';
  static const String _ruta = '/api/json/v1/1';

  // Busca recetas por nombre (o parte del nombre).
  Future<List<Receta>> buscarPorNombre(String nombre) {
    final url = Uri.https(_host, '$_ruta/search.php', {'s': nombre});
    return _obtenerRecetas(url);
  }

  // Pide UNA receta al azar (random.php no necesita parámetros).
  Future<Receta> obtenerAleatoria() async {
    final url = Uri.https(_host, '$_ruta/random.php');
    final recetas = await _obtenerRecetas(url);

    if (recetas.isEmpty) {
      throw const ApiException('No se pudo obtener una receta. Intenta de nuevo.');
    }
    return recetas.first;
  }

  // Método privado compartido: hace la petición, convierte el JSON
  // y traduce los errores técnicos a mensajes entendibles.
  Future<List<Receta>> _obtenerRecetas(Uri url) async {
    try {
      final respuesta =
          await http.get(url).timeout(const Duration(seconds: 10));

      if (respuesta.statusCode != 200) {
        throw ApiException(
          'El servidor respondió con un error (${respuesta.statusCode}).',
        );
      }

      final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
      final lista = datos['meals'];

      // Si no hay resultados, la API devuelve "meals": null.
      if (lista == null) return [];

      return (lista as List)
          .map((item) => Receta.fromJson(item as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw const ApiException(
        'Sin conexión a internet. Revisa tu red e intenta de nuevo.',
      );
    } on http.ClientException {
      throw const ApiException('No se pudo conectar con el servidor.');
    } on TimeoutException {
      throw const ApiException(
        'La conexión tardó demasiado. Intenta de nuevo.',
      );
    } on FormatException {
      throw const ApiException('La respuesta del servidor no es válida.');
    }
  }
}