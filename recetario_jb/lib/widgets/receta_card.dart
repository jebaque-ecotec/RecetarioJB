import 'package:material_ui/material_ui.dart';

// Tarjeta reutilizable: se usa en Inicio y en Favoritos.
class RecetaCard extends StatelessWidget {
  final String nombre;
  final String categoria;
  final VoidCallback onTap;

  const RecetaCard({
    super.key,
    required this.nombre,
    required this.categoria,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        // Más adelante aquí pondremos la imagen real de la receta.
        leading: const CircleAvatar(child: Icon(Icons.restaurant)),
        title: Text(nombre),
        subtitle: Text(categoria),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}