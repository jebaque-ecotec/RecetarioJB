import 'package:material_ui/material_ui.dart';
import '../models/receta_prueba.dart';
import '../widgets/receta_card.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _indice = 0; // 0 = Inicio, 1 = Favoritos
  final List<String> _titulos = ['Recetario', 'Favoritos'];

  @override
  Widget build(BuildContext context) {
    final paginas = [const _ListaRecetas(), const FavoritesScreen()];

    return Scaffold(
      appBar: AppBar(title: Text(_titulos[_indice])),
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

// Lista de recetas de prueba. Al tocar una tarjeta, se abre el detalle
// y se le pasa la receta seleccionada.
class _ListaRecetas extends StatelessWidget {
  const _ListaRecetas();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: recetasPrueba.length,
      itemBuilder: (context, index) {
        final receta = recetasPrueba[index];
        return RecetaCard(
          nombre: receta.nombre,
          categoria: receta.categoria,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailScreen(receta: receta)),
            );
          },
        );
      },
    );
  }
}