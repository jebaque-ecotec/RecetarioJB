import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/receta.dart';

// Aquí vive TODA la comunicación con la API. Las pantallas no usan http.
class RecetaService {
  static const String _host = 'www.themealdb.com';
  static const String _ruta = '/api/json/v1/1';

  Future<List<Receta>> buscarPorNombre(String nombre) async {
    // Uri.https arma la URL y codifica espacios y tildes por nosotros.
    final url = Uri.https(_host, '$_ruta/search.php', {'s': nombre});

    final respuesta = await http.get(url).timeout(const Duration(seconds: 10));

    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor (${respuesta.statusCode})');
    }

    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final lista = datos['meals'];

    // Si no hay resultados, la API devuelve "meals": null.
    if (lista == null) return [];

    return (lista as List)
        .map((item) => Receta.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}