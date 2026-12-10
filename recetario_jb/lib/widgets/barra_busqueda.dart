import 'package:material_ui/material_ui.dart';

// Buscador con Form y validación (requisito R7).
class BarraBusqueda extends StatefulWidget {
  final ValueChanged<String> onBuscar;

  const BarraBusqueda({super.key, required this.onBuscar});

  @override
  State<BarraBusqueda> createState() => _BarraBusquedaState();
}

class _BarraBusquedaState extends State<BarraBusqueda> {
  final _formKey = GlobalKey<FormState>();
  final _controlador = TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  // Devuelve un mensaje de error, o null si el texto es válido.
  String? _validar(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return 'Escribe el nombre de una receta';
    if (texto.length < 3) return 'Escribe al menos 3 letras';
    if (!RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ ]+$').hasMatch(texto)) {
      return 'Usa solo letras, sin números ni símbolos';
    }
    return null;
  }

  void _buscar() {
    if (_formKey.currentState!.validate()) {
      widget.onBuscar(_controlador.text.trim());
    }
  }

  void _limpiar() {
    _controlador.clear();
    _formKey.currentState!.reset();
    widget.onBuscar('');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Form(
        key: _formKey,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _controlador,
                validator: _validar,
                textInputAction: TextInputAction.search,
                onFieldSubmitted: (_) => _buscar(),
                decoration: InputDecoration(
                  hintText: 'Buscar receta',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _limpiar,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: _buscar,
                child: const Icon(Icons.search),
              ),
            ),
          ],
        ),
      ),
    );
  }
}