import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';
import '../widgets/receta_card.dart';
import 'detail_screen.dart';

// Esta pantalla NO tiene Scaffold propio: el AppBar y el menú inferior
// los pone HomeScreen. Por ahora muestra 2 recetas de prueba.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritos = recetasPrueba.take(2).toList();

    return ListView.builder(
      itemCount: favoritos.length,
      itemBuilder: (context, index) {
        final receta = favoritos[index];
        return RecetaCard(
          nombre: receta.nombre,
          categoria: receta.categoria,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(receta: receta)),
            );
          },
        );
      },
    );
  }
}