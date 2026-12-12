// Modelo real: se llena con el JSON que devuelve TheMealDB
// y también se puede guardar/recuperar del teléfono.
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

  // JSON de la API -> Receta.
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

  // Receta -> Map, para guardarla en el teléfono (formato propio de la app).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'categoria': categoria,
      'area': area,
      'instrucciones': instrucciones,
      'imagen': imagen,
      'ingredientes': ingredientes,
    };
  }

  // Map guardado en el teléfono -> Receta.
  factory Receta.fromMap(Map<String, dynamic> map) {
    final lista = map['ingredientes'] as List? ?? [];

    return Receta(
      id: _texto(map['id']),
      nombre: _texto(map['nombre']),
      categoria: _texto(map['categoria']),
      area: _texto(map['area']),
      instrucciones: _texto(map['instrucciones']),
      imagen: _texto(map['imagen']),
      ingredientes: lista.map((e) => e.toString()).toList(),
    );
  }
}

// Null safety: cualquier campo puede venir null.
// Esta función lo convierte en un String vacío para que la app no se caiga.
String _texto(dynamic valor) => (valor ?? '').toString().trim();