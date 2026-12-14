#RecetarioJB 🍲
App móvil en Flutter para buscar, ver y guardar recetas de todo el mundo, usando la API pública TheMealDB.

Proyecto de la Actividad Integradora — Programación para Dispositivos Móviles (Programación IV)
Universidad ECOTEC · Autora: Jessy Baque Arcia

Repositorio: https://github.com/jebaque-ecotec/RecetarioJB

Qué hace la app
Muestra una lista de recetas con imagen, nombre, categoría y área.
Busca recetas por nombre, con chips de categoría para filtrar.
Abre el detalle de cada receta con ingredientes, contador de ingredientes, instrucciones y botón de favoritos.
Guarda favoritos para consultarlos después, sin volver a buscarlos.
Botón “Sorpréndeme”: pide una receta aleatoria a TheMealDB (random.php) y abre su detalle.
Guarda el tema (claro / oscuro) y los favoritos aunque cierres y reabras la app.
Muestra estado de carga mientras llegan los datos y estado de error con botón Reintentar si falla la conexión o la API.
Capturas
Pega aquí tus capturas reales cuando las subas a GitHub (o déjalas en assets/ y cambia las rutas).

Inicio	Detalle	Favoritos
Lista de recetas, buscador, chips y botón Sorpréndeme	Ingredientes, instrucciones y favoritos	Recetas guardadas
Funcionalidades
 Lista de recetas desde TheMealDB
 Búsqueda + chips de categoría
 Pantalla de detalle con contador de ingredientes
 Favoritos con persistencia local
 Tema claro / oscuro con persistencia local
 Botón Sorpréndeme (receta aleatoria)
 Estado de carga
 Estado de error + Reintentar
 Feedback visual al guardar / quitar favoritos (SnackBar + tooltip)
 Logotipo en el AppBar de HomeScreen
Tecnologías
Flutter + Dart
TheMealDB API — REST, con http
Future / async-await para pedir datos y manejar carga y error
SharedPreferences para persistencia local de favoritos y tema
Git + GitHub — ramas feature/*, Pull Requests y revisión de código
GitHub Desktop para historial y commits
API utilizada
Base: https://www.themealdb.com/api/json/v1/1/
Documentación: https://www.themealdb.com/api.php
Ejemplos usados:
Buscar por nombre: search.php?s=
Receta aleatoria: random.php
Detalle por ID: lookup.php?i=
Cómo correr el proyecto
El proyecto Flutter está en la carpeta recetario_jb/.

# 1. Clonar el repo
git clone https://github.com/jebaque-ecotec/RecetarioJB.git
cd RecetarioJB/recetario_jb

# 2. Instalar dependencias
flutter pub get

# 3. Correr en emulador o celular conectado
flutter run
Requisitos: tener instalado Flutter / Dart y un emulador Android o un celular con depuración USB.
<img width="361" height="789" alt="image" src="https://github.com/user-attachments/assets/8e774f30-c72f-4f2b-a78e-9fbffa7dae76" />
<img width="361" height="789" alt="image" src="https://github.com/user-attachments/assets/a8137e29-a17d-4c11-ad4f-7cf6e4f15e3f" />

Estructura del proyecto
recetario_jb/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── receta.dart              # Modelo de receta de TheMealDB
│   ├── screens/
│   │   ├── home_screen.dart         # Lista, búsqueda, chips, botón Sorpréndeme
│   │   ├── detail_screen.dart       # Detalle, ingredientes, favoritos
│   │   └── favorites_screen.dart    # Favoritos guardados
│   ├── services/
│   │   └── receta_service.dart      # Llamadas a TheMealDB (search, random, lookup)
│   └── widgets/
│       └── lista_recetas.dart       # Lista reutilizable + estado de carga / error
├── pubspec.yaml
└── README.md
Si tus carpetas tienen otros nombres, ajusta esta lista a lo que realmente tienes en lib/.

Cómo funciona lo más importante
1. Pedir datos a la API
receta_service.dart hace GET a TheMealDB y convierte el JSON a objetos Receta. La pantalla espera ese Future y muestra carga, datos o error según el resultado.

2. Botón Sorpréndeme
En home_screen.dart, la función _sorprendeme() pide una receta aleatoria con random.php. Usa la bandera _buscandoAleatoria para evitar toques repetidos y el contador _numeroPeticion para ignorar respuestas viejas si el usuario busca dos veces seguidas. Si sale bien, abre DetailScreen; si falla, muestra un SnackBar.

3. Persistencia
Favoritos y tema se guardan con SharedPreferences. Al reabrir la app se leen esos valores y se muestran los mismos favoritos y el mismo tema que había antes de cerrar.

Colaboración
Este repo tiene 2 colaboradores aceptados en Settings → Collaborators:

Estalin Leon — Estalin34
Juan Artos — jartoscuesta-boop
Pull Requests recibidos en este repo
Los 2 PR recibidos son de Juan Artos y en el momento del informe estaban en estado Open, pendientes de revisión y merge:

PR	Rama	Qué mejora	Archivo
#1	feature/mejora-busqueda → main	Logotipo / insignia en el AppBar de HomeScreen con los colores del ColorScheme	recetario_jb/lib/screens/home_screen.dart
#2	feature/mejora-interfaz → main	Detalle con contador de ingredientes, tarjetas con borde, íconos y feedback con SnackBar + tooltip	recetario_jb/lib/screens/detail_screen.dart
Rotación de mejoras
Estudiante	Mejora en el repo de
Jessy Baque Arcia	Stalin Leon
Juan Artos	Jessy Baque Arcia
Stalin Leon	Juan Artos
Equipo
Integrante	Usuario de GitHub	Repositorio
Jessy Baque Arcia	jebaque-ecotec	https://github.com/jebaque-ecotec/RecetarioJB
Juan Artos	jartoscuesta-boop	https://github.com/jartoscuesta-boop/pokedex-flutter-ecotec
Stalin Leon	Estalin34	https://github.com/Estalin34/IntegrativeActivityd1
Enlaces
Repositorio: https://github.com/jebaque-ecotec/RecetarioJB
APK (Releases): pendiente de publicar
Video de la app: pendiente / no aplica
Estado
App funcional en main. Los PR #1 y #2 están abiertos para revisión antes de hacer merge. El README ya reemplaza la plantilla por defecto de Flutter.

Hecho con Flutter + TheMealDB · ECOTEC — Programación para Dispositivos Móviles
