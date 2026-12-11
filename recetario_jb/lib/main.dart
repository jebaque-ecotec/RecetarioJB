import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';
import 'services/receta_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final recetas = await RecetaService().buscarPorNombre('chicken');
  debugPrint('Recetas encontradas: ${recetas.length}');
  debugPrint('Primera: ${recetas.first.nombre} | ${recetas.first.ingredientes.length} ingredientes');
  runApp(const RecetarioApp());
}

class RecetarioApp extends StatefulWidget {
  const RecetarioApp({super.key});

  @override
  State<RecetarioApp> createState() => _RecetarioAppState();
}

class _RecetarioAppState extends State<RecetarioApp> {
  ThemeMode _modo = ThemeMode.light;

  void _cambiarTema(bool oscuro) {
    setState(() => _modo = oscuro ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recetario',
      debugShowCheckedModeBanner: false,
      themeMode: _modo,
      theme: ThemeData(colorSchemeSeed: Colors.orange, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.orange,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: HomeScreen(
        modoOscuro: _modo == ThemeMode.dark,
        onCambiarTema: _cambiarTema,
      ),
    );
  }
}