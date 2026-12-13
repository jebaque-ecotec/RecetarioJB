import 'package:material_ui/material_ui.dart';

class BotonSorprendeme extends StatelessWidget {
  final bool cargando;
  final VoidCallback onPressed;

  const BotonSorprendeme({
    super.key,
    required this.cargando,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      // Con onPressed: null el botón se desactiva mientras carga.
      onPressed: cargando ? null : onPressed,
      icon: cargando
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.casino),
      label: const Text('Sorpréndeme'),
    );
  }
}