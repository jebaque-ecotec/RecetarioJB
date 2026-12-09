import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';

class DetailScreen extends StatelessWidget {
  final RecetaPrueba receta;

  const DetailScreen({super.key, required this.receta});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(receta.nombre)),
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