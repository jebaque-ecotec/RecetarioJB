import 'package:material_ui/material_ui.dart';

// Tarjeta reutilizable: se usa en Inicio y en Favoritos.
class RecetaCard extends StatelessWidget {
  final String nombre;
  final String categoria;
  final String imagenUrl;
  final bool esFavorito;
  final VoidCallback onTap;
  final VoidCallback onFavorito;

  const RecetaCard({
    super.key,
    required this.nombre,
    required this.categoria,
    required this.imagenUrl,
    required this.esFavorito,
    required this.onTap,
    required this.onFavorito,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imagenUrl,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            cacheWidth: 112,
            // Si la imagen no carga, se muestra un ícono en su lugar.
            errorBuilder: (_, __, ___) => const SizedBox(
              width: 56,
              height: 56,
              child: Icon(Icons.restaurant),
            ),
          ),
        ),
        title: Text(nombre, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(categoria),
        trailing: IconButton(
          icon: Icon(
            esFavorito ? Icons.favorite : Icons.favorite_border,
            color: esFavorito ? Colors.red : null,
          ),
          onPressed: onFavorito,
        ),
        onTap: onTap,
      ),
    );
  }
}