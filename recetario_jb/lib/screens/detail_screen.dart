import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';

class DetailScreen extends StatefulWidget {
  final Receta receta;
  final bool esFavorito;
  final VoidCallback onFavorito;

  const DetailScreen({
    super.key,
    required this.receta,
    required this.esFavorito,
    required this.onFavorito,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Copia local para que el corazón cambie al instante en esta pantalla.
  late bool _esFavorito = widget.esFavorito;

  void _alternar() {
    widget.onFavorito(); // avisa a HomeScreen para actualizar los favoritos
    setState(() => _esFavorito = !_esFavorito);
  }

  @override
  Widget build(BuildContext context) {
    final receta = widget.receta;
    final estilos = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(receta.nombre),
        actions: [
          IconButton(
            icon: Icon(
              _esFavorito ? Icons.favorite : Icons.favorite_border,
              color: _esFavorito ? Colors.red : null,
            ),
            onPressed: _alternar,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                receta.imagen,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progreso) {
                  if (progreso == null) return child;
                  return const SizedBox(
                  height: 220,
                  child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (_, _, _) => const SizedBox(
                  height: 220,
                  child: Center(child: Icon(Icons.restaurant_menu, size: 96)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(receta.nombre, style: estilos.headlineSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                if (receta.categoria.isNotEmpty)
                  Chip(label: Text(receta.categoria)),
                if (receta.area.isNotEmpty) Chip(label: Text(receta.area)),
              ],
            ),
            const SizedBox(height: 16),
            Text('Ingredientes', style: estilos.titleMedium),
            const SizedBox(height: 8),
            for (final ingrediente in receta.ingredientes)
              Text('• $ingrediente'),
            const SizedBox(height: 16),
            Text('Instrucciones', style: estilos.titleMedium),
            const SizedBox(height: 8),
            Text(receta.instrucciones),
          ],
        ),
      ),
    );
  }
}