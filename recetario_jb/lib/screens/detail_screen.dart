import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';

class DetailScreen extends StatefulWidget {
  final RecetaPrueba receta;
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
    widget.onFavorito(); // avisa a HomeScreen para actualizar la lista
    setState(() => _esFavorito = !_esFavorito);
  }

  @override
  Widget build(BuildContext context) {
    final receta = widget.receta;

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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Icon(Icons.restaurant_menu, size: 96)),
            const SizedBox(height: 16),
            Text(
              receta.nombre,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Chip(label: Text(receta.categoria)),
            const SizedBox(height: 12),
            Text(receta.descripcion),
          ],
        ),
      ),
    );
  }
}