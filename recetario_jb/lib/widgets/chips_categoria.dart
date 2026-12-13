import 'package:material_ui/material_ui.dart';

// Fila de chips para filtrar las recetas por categoría.
class ChipsCategoria extends StatelessWidget {
  final List<String> categorias;
  final String? seleccionada; // null significa "Todas"
  final ValueChanged<String?> onSeleccionar;

  const ChipsCategoria({
    super.key,
    required this.categorias,
    required this.seleccionada,
    required this.onSeleccionar,
  });

  @override
  Widget build(BuildContext context) {
    // Con una sola categoría no hay nada que filtrar: no mostramos chips.
    if (categorias.length < 2) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Align(
        alignment: Alignment.centerLeft,
        // Wrap acomoda los chips en varias filas si no caben en una.
        child: Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Todas'),
              selected: seleccionada == null,
              onSelected: (_) => onSeleccionar(null),
            ),
            for (final categoria in categorias)
              ChoiceChip(
                label: Text(categoria),
                selected: seleccionada == categoria,
                onSelected: (_) => onSeleccionar(categoria),
              ),
          ],
        ),
      ),
    );
  }
}