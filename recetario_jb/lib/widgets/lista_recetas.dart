import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import 'receta_card.dart';

// Lista reutilizable: la usan Inicio (resultados) y Favoritos (marcadas).
class ListaRecetas extends StatelessWidget {
  final List<Receta> recetas;
  final Set<String> favoritos; // ids de las recetas favoritas
  final ValueChanged<Receta> onTapReceta;
  final ValueChanged<Receta> onFavorito;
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
      // Espacio abajo para que el botón flotante no tape la última receta.
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: recetas.length,
      itemBuilder: (context, index) {
        final receta = recetas[index];
        return RecetaCard(
          nombre: receta.nombre,
          categoria: receta.categoria,
          imagenUrl: receta.imagen,
          esFavorito: favoritos.contains(receta.id),
          onTap: () => onTapReceta(receta),
          onFavorito: () => onFavorito(receta),
        );
      },
    );
  }
}