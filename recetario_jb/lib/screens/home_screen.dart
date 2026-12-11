import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/receta_service.dart';
import '../widgets/barra_busqueda.dart';
import '../widgets/lista_recetas.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool modoOscuro;
  final ValueChanged<bool> onCambiarTema;

  const HomeScreen({
    super.key,
    required this.modoOscuro,
    required this.onCambiarTema,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _busquedaInicial = 'chicken';

  final RecetaService _servicio = RecetaService();

  int _indice = 0; // 0 = Inicio, 1 = Favoritos
  final List<String> _titulos = ['Recetario JB', 'Favoritos'];

  List<Receta> _recetas = [];
  final Map<String, Receta> _favoritos = {}; // id -> receta
  bool _cargando = false;

  @override
  void initState() {
    super.initState();
    _cargarRecetas(_busquedaInicial); // al abrir la app trae recetas reales
  }

  Future<void> _cargarRecetas(String texto) async {
    setState(() => _cargando = true);
    try {
      final resultado = await _servicio.buscarPorNombre(texto);
      if (!mounted) return;
      setState(() => _recetas = resultado);
    } catch (e) {
      // En la Etapa 4 aquí mostraremos un mensaje de error al usuario.
      debugPrint('Error al cargar recetas: $e');
      if (!mounted) return;
      setState(() => _recetas = []);
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  void _alternarFavorito(Receta receta) {
    setState(() {
      if (_favoritos.containsKey(receta.id)) {
        _favoritos.remove(receta.id);
      } else {
        _favoritos[receta.id] = receta;
      }
    });
  }

  void _abrirDetalle(Receta receta) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          receta: receta,
          esFavorito: _favoritos.containsKey(receta.id),
          onFavorito: () => _alternarFavorito(receta),
        ),
      ),
    );
  }

  Widget _construirLogo(BuildContext context) {
    final esquema = Theme.of(context).colorScheme;
    final icono = _indice == 0 ? Icons.restaurant_menu : Icons.favorite;

    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: esquema.primaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        icono,
        size: 20,
        color: esquema.onPrimaryContainer,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final idsFavoritos = _favoritos.keys.toSet();

    final paginas = [
      Column(
        children: [
          BarraBusqueda(
            // Si el usuario limpia el buscador, volvemos a la lista inicial.
            onBuscar: (texto) =>
                _cargarRecetas(texto.isEmpty ? _busquedaInicial : texto),
          ),
          Expanded(
            child: _cargando
                ? const Center(child: CircularProgressIndicator())
                : ListaRecetas(
                    recetas: _recetas,
                    favoritos: idsFavoritos,
                    onTapReceta: _abrirDetalle,
                    onFavorito: _alternarFavorito,
                    mensajeVacio: 'No se encontraron recetas',
                  ),
          ),
        ],
      ),
      FavoritesScreen(
        recetas: _favoritos.values.toList(),
        favoritos: idsFavoritos,
        onTapReceta: _abrirDetalle,
        onFavorito: _alternarFavorito,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _construirLogo(context),
            const SizedBox(width: 10),
            Text(_titulos[_indice]),
          ],
        ),
        actions: [
          const Icon(Icons.dark_mode),
          Switch(
            value: widget.modoOscuro,
            onChanged: widget.onCambiarTema,
          ),
        ],
      ),
      body: paginas[_indice],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indice,
        onTap: (i) => setState(() => _indice = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
        ],
      ),
    );
  }
}