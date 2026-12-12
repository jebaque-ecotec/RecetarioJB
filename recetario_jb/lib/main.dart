import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';
import 'services/almacenamiento_services.dart';

Future<void> main() async {
  // Necesario para usar plugins (shared_preferences) antes de runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Leemos el tema guardado ANTES de abrir la app, así no parpadea.
  final oscuro = await AlmacenamientoService().cargarTemaOscuro();

  runApp(RecetarioApp(modoOscuroInicial: oscuro));
}

class RecetarioApp extends StatefulWidget {
  final bool modoOscuroInicial;

  const RecetarioApp({super.key, required this.modoOscuroInicial});

  @override
  State<RecetarioApp> createState() => _RecetarioAppState();
}

class _RecetarioAppState extends State<RecetarioApp> {
  final AlmacenamientoService _almacenamiento = AlmacenamientoService();

  late ThemeMode _modo =
      widget.modoOscuroInicial ? ThemeMode.dark : ThemeMode.light;

  void _cambiarTema(bool oscuro) {
    setState(() => _modo = oscuro ? ThemeMode.dark : ThemeMode.light);
    _almacenamiento.guardarTemaOscuro(oscuro); // se guarda en el teléfono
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