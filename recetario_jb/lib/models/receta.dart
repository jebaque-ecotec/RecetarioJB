// Modelo real: se llena con el JSON que devuelve TheMealDB.
class Receta {
  final String id;
  final String nombre;
  final String categoria;
  final String area;
  final String instrucciones;
  final String imagen;
  final List<String> ingredientes;

  const Receta({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.area,
    required this.instrucciones,
    required this.imagen,
    required this.ingredientes,
  });

  // Convierte un Map (el JSON ya decodificado) en un objeto Receta.
  factory Receta.fromJson(Map<String, dynamic> json) {
    // La API trae los ingredientes en campos separados:
    // strIngredient1..strIngredient20 y strMeasure1..strMeasure20.
    final ingredientes = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingrediente = _texto(json['strIngredient$i']);
      final medida = _texto(json['strMeasure$i']);
      if (ingrediente.isNotEmpty) {
        ingredientes.add(medida.isEmpty ? ingrediente : '$medida $ingrediente');
      }
    }

    return Receta(
      id: _texto(json['idMeal']),
      nombre: _texto(json['strMeal']),
      categoria: _texto(json['strCategory']),
      area: _texto(json['strArea']),
      instrucciones: _texto(json['strInstructions']),
      imagen: _texto(json['strMealThumb']),
      ingredientes: ingredientes,
    );
  }
}

// Null safety: la API puede devolver null en cualquier campo.
// Esta función lo convierte en un String vacío para que la app no se caiga.
String _texto(dynamic valor) => (valor ?? '').toString().trim();