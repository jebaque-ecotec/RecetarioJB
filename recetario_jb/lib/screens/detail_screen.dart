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
    final nuevoEstado = !_esFavorito;
    setState(() => _esFavorito = nuevoEstado);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            nuevoEstado
                ? 'Agregado a favoritos'
                : 'Eliminado de favoritos',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final receta = widget.receta;
    final esquema = Theme.of(context).colorScheme;
    final estilos = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          receta.nombre,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: _esFavorito ? 'Quitar de favoritos' : 'Guardar en favoritos',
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
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                receta.imagen,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  color: esquema.surfaceContainerHighest,
                  child: Center(
                    child: Icon(
                      Icons.restaurant_menu,
                      size: 84,
                      color: esquema.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              receta.nombre,
              style: estilos.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            if (receta.categoria.isNotEmpty || receta.area.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (receta.categoria.isNotEmpty)
                    Chip(
                      avatar: const Icon(Icons.category_outlined, size: 18),
                      label: Text(receta.categoria),
                    ),
                  if (receta.area.isNotEmpty)
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(receta.area),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            Card(
              elevation: 0,
              color: esquema.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: esquema.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.shopping_basket_outlined,
                          size: 20,
                          color: esquema.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Ingredientes (${receta.ingredientes.length})',
                          style: estilos.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    if (receta.ingredientes.isEmpty)
                      Text(
                        'Sin ingredientes registrados.',
                        style: estilos.bodyMedium,
                      )
                    else
                      for (final ingrediente in receta.ingredientes)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '• ',
                                style: estilos.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  ingrediente,
                                  style: estilos.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0,
              color: esquema.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: esquema.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 20,
                          color: esquema.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Instrucciones',
                          style: estilos.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      receta.instrucciones.isNotEmpty
                          ? receta.instrucciones
                          : 'Sin instrucciones disponibles.',
                      style: estilos.bodyMedium?.copyWith(height: 1.45),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}