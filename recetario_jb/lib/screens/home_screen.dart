import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/receta_service.dart';
import '../widgets/barra_busqueda.dart';
import '../widgets/lista_recetas.dart';
import '../widgets/mensaje_error.dart';
import '../widgets/chips_categoria.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';
import '../services/almacenamiento_services.dart';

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
  final AlmacenamientoService _almacenamiento = AlmacenamientoService();

  int _indice = 0; // 0 = Inicio, 1 = Favoritos
  final List<String> _titulos = ['Recetario', 'Favoritos'];

  List<Receta> _recetas = [];
  final Map<String, Receta> _favoritos = {}; // id -> receta

  // Los 3 estados de la pantalla de Inicio:
  bool _cargando = true; // mostrando el círculo de carga
  String? _error; // null = no hay error; si no, el mensaje a mostrar
  String _ultimaBusqueda = _busquedaInicial; // para el botón "Reintentar"

  // Sirve para ignorar respuestas viejas si el usuario busca dos veces seguidas.
  int _numeroPeticion = 0;

  // true mientras se pide la receta aleatoria (evita toques repetidos).
  bool _buscandoAleatoria = false;

  // Categoría elegida en los chips. null = "Todas".
  String? _categoriaSeleccionada;

  @override
  void initState() {
    super.initState();
    _cargarRecetas(_busquedaInicial);
    _cargarFavoritosGuardados();
  }

  // Recupera los favoritos que quedaron guardados en el teléfono.
  Future<void> _cargarFavoritosGuardados() async {
    final guardados = await _almacenamiento.cargarFavoritos();
    if (!mounted) return;
    setState(() {
      for (final receta in guardados) {
        _favoritos[receta.id] = receta;
      }
    });
  }

  Future<void> _cargarRecetas(String texto) async {
    final miPeticion = ++_numeroPeticion;

    setState(() {
      _cargando = true;
      _error = null;
      _ultimaBusqueda = texto;
    });

    try {
      final resultado = await _servicio.buscarPorNombre(texto);
      if (!mounted || miPeticion != _numeroPeticion) return;
      setState(() {
        _recetas = resultado;
        _categoriaSeleccionada = null; // nueva búsqueda = sin filtro
        _cargando = false;
      });
    } catch (e) {
      if (!mounted || miPeticion != _numeroPeticion) return;
      setState(() {
        _recetas = [];
        _error = e is ApiException ? e.mensaje : 'Ocurrió un error inesperado.';
        _cargando = false;
      });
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
    // Cada cambio se guarda en el teléfono.
    _almacenamiento.guardarFavoritos(_favoritos.values.toList());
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

  // Categorías que existen en los resultados actuales (ordenadas A-Z).
  List<String> get _categorias {
    final lista = _recetas
        .map((r) => r.categoria)
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList();
    lista.sort();
    return lista;
  }

  // Resultados filtrados por la categoría elegida (null = todos).
  List<Receta> get _recetasVisibles {
    final categoria = _categoriaSeleccionada;
    if (categoria == null) return _recetas;
    return _recetas.where((r) => r.categoria == categoria).toList();
  }

  // Botón "Sorpréndeme": pide una receta al azar y abre su detalle.
  Future<void> _sorprendeme() async {
    if (_buscandoAleatoria) return;
    setState(() => _buscandoAleatoria = true);

    try {
      final receta = await _servicio.obtenerAleatoria();
      if (!mounted) return;
      _abrirDetalle(receta);
    } catch (e) {
      if (!mounted) return;
      final mensaje =
          e is ApiException ? e.mensaje : 'Ocurrió un error inesperado.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje)),
      );
    } finally {
      if (mounted) setState(() => _buscandoAleatoria = false);
    }
  }

  // Decide qué mostrar en Inicio: carga, error o la lista.
  Widget _construirResultados(Set<String> idsFavoritos) {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    final error = _error;
    if (error != null) {
      return MensajeError(
        mensaje: error,
        onReintentar: () => _cargarRecetas(_ultimaBusqueda),
      );
    }

    return ListaRecetas(
      recetas: _recetasVisibles,
      favoritos: idsFavoritos,
      onTapReceta: _abrirDetalle,
      onFavorito: _alternarFavorito,
      mensajeVacio: 'No se encontraron recetas',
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
          if (!_cargando && _error == null)
            ChipsCategoria(
              categorias: _categorias,
              seleccionada: _categoriaSeleccionada,
              onSeleccionar: (categoria) =>
                  setState(() => _categoriaSeleccionada = categoria),
            ),
          Expanded(child: _construirResultados(idsFavoritos)),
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
         children: [
          Image.asset('assets/icon/logo.png', height: 28),
          const SizedBox(width: 8),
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
      // El botón solo aparece en la pestaña Inicio.
      floatingActionButton: _indice == 0
          ? FloatingActionButton.extended(
              onPressed: _buscandoAleatoria ? null : _sorprendeme,
              icon: _buscandoAleatoria
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.casino),
              label: const Text('Sorpréndeme'),
            )
          : null,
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