import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';
import 'receta_card.dart';

// Lista reutilizable: la usan Inicio (todas) y Favoritos (solo las marcadas).
class ListaRecetas extends StatelessWidget {
  final List<RecetaPrueba> recetas;
  final Set<String> favoritos;
  final ValueChanged<RecetaPrueba> onTapReceta;
  final ValueChanged<RecetaPrueba> onFavorito;
  final String mensajeVacio;

  const ListaRecetas({
    super.key,
    required this.recetas,
    required this.favoritos,
    required this.onTapReceta,
    required this.onFavorito,
    required this.mensajeVacio,
  });

  @override
  Widget build(BuildContext context) {
    if (recetas.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(mensajeVacio, textAlign: TextAlign.center),
        ),
      );
    }

    return ListView.builder(
      itemCount: recetas.length,
      itemBuilder: (context, index) {
        final receta = recetas[index];
        return RecetaCard(
          nombre: receta.nombre,
          categoria: receta.categoria,
          esFavorito: favoritos.contains(receta.nombre),
          onTap: () => onTapReceta(receta),
          onFavorito: () => onFavorito(receta),
        );
      },
    );
  }
}