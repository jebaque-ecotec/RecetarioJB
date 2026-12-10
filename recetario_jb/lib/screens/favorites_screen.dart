import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';
import '../widgets/lista_recetas.dart';

// Sin Scaffold propio: el AppBar y el menú inferior los pone HomeScreen.
class FavoritesScreen extends StatelessWidget {
  final List<RecetaPrueba> recetas;
  final Set<String> favoritos;
  final ValueChanged<RecetaPrueba> onTapReceta;
  final ValueChanged<RecetaPrueba> onFavorito;

  const FavoritesScreen({
    super.key,
    required this.recetas,
    required this.favoritos,
    required this.onTapReceta,
    required this.onFavorito,
  });

  @override
  Widget build(BuildContext context) {
    return ListaRecetas(
      recetas: recetas,
      favoritos: favoritos,
      onTapReceta: onTapReceta,
      onFavorito: onFavorito,
      mensajeVacio: 'Aún no tienes favoritos.\nToca el corazón en una receta.',
    );
  }
}
