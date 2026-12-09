// Modelo TEMPORAL con datos falsos. 
// por el modelo real que se llena con el JSON de la API.
class RecetaPrueba {
  final String nombre;
  final String categoria;
  final String descripcion;

  const RecetaPrueba({
    required this.nombre,
    required this.categoria,
    required this.descripcion,
  });
}

const List<RecetaPrueba> recetasPrueba = [
  RecetaPrueba(
    nombre: 'Encebollado',
    categoria: 'Seafood',
    descripcion: 'Sopa de pescado con yuca y cebolla curtida. Muy popular en la costa.',
  ),
  RecetaPrueba(
    nombre: 'Seco de pollo',
    categoria: 'Chicken',
    descripcion: 'Pollo guisado con cilantro y naranjilla, servido con arroz.',
  ),
  RecetaPrueba(
    nombre: 'Ceviche',
    categoria: 'Seafood',
    descripcion: 'Camarones o pescado en limón con cebolla, tomate y cilantro.',
  ),
  RecetaPrueba(
    nombre: 'Locro de papa',
    categoria: 'Vegetarian',
    descripcion: 'Sopa cremosa de papa con queso y aguacate.',
  ),
  RecetaPrueba(
    nombre: 'Tres leches',
    categoria: 'Dessert',
    descripcion: 'Bizcocho bañado en tres tipos de leche, con crema encima.',
  ),
];