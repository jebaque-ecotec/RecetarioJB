import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';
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
  int _indice = 0; // 0 = Inicio, 1 = Favoritos
  final List<String> _titulos = ['Recetario JB', 'Favoritos'];

  final Set<String> _favoritos = {}; // nombres de las recetas favoritas
  String _busqueda = '';

  void _alternarFavorito(RecetaPrueba receta) {
    setState(() {
      if (_favoritos.contains(receta.nombre)) {
        _favoritos.remove(receta.nombre);
      } else {
        _favoritos.add(receta.nombre);
      }
    });
  }

  void _abrirDetalle(RecetaPrueba receta) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          receta: receta,
          esFavorito: _favoritos.contains(receta.nombre),
          onFavorito: () => _alternarFavorito(receta),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filtra por el texto buscado (sin importar mayúsculas).
    final filtradas = recetasPrueba
        .where((r) => r.nombre.toLowerCase().contains(_busqueda.toLowerCase()))
        .toList();

    final soloFavoritas =
        recetasPrueba.where((r) => _favoritos.contains(r.nombre)).toList();

    final paginas = [
      Column(
        children: [
          BarraBusqueda(onBuscar: (texto) => setState(() => _busqueda = texto)),
          Expanded(
            child: ListaRecetas(
              recetas: filtradas,
              favoritos: _favoritos,
              onTapReceta: _abrirDetalle,
              onFavorito: _alternarFavorito,
              mensajeVacio: 'No se encontraron recetas',
            ),
          ),
        ],
      ),
      FavoritesScreen(
        recetas: soloFavoritas,
        favoritos: _favoritos,
        onTapReceta: _abrirDetalle,
        onFavorito: _alternarFavorito,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_indice]),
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