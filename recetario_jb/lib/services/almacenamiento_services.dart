import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/receta.dart';

// Guarda y recupera datos en el teléfono (sobreviven al cerrar la app).
// shared_preferences solo guarda datos simples (texto, bool, número),
// por eso la lista de recetas se convierte a un texto JSON.
class AlmacenamientoService {
  static const String _claveFavoritos = 'favoritos';
  static const String _claveTemaOscuro = 'tema_oscuro';

  // ---------- Tema ----------

  Future<bool> cargarTemaOscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_claveTemaOscuro) ?? false; // por defecto: claro
  }

  Future<void> guardarTemaOscuro(bool oscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_claveTemaOscuro, oscuro);
  }

  // ---------- Favoritos ----------

  Future<List<Receta>> cargarFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_claveFavoritos);

    if (texto == null) return []; // todavía no hay favoritos guardados

    try {
      final lista = jsonDecode(texto) as List;
      return lista
          .map((item) => Receta.fromMap(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return []; // si los datos están dañados, empezamos de cero
    }
  }

  Future<void> guardarFavoritos(List<Receta> recetas) async {
    final prefs = await SharedPreferences.getInstance();
    final texto = jsonEncode(recetas.map((r) => r.toMap()).toList());
    await prefs.setString(_claveFavoritos, texto);
  }
}