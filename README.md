# 🍲 RecetarioJB

Aplicación móvil desarrollada en **Flutter** para buscar, visualizar y guardar recetas de diferentes partes del mundo utilizando la API pública **TheMealDB**.

**Proyecto:** Actividad Integradora - Programación para Dispositivos Móviles (Programación IV)  
**Universidad:** ECOTEC  
**Autora:** Jessy Baque Arcia

🔗 **Repositorio:** [RecetarioJB](https://github.com/jebaque-ecotec/RecetarioJB)

---

## 📱 ¿Qué hace la aplicación?

RecetarioJB permite:

- 🍽️ Visualizar recetas con imagen, nombre, categoría y procedencia.
- 🔎 Buscar recetas por nombre.
- 🏷️ Filtrar recetas mediante categorías.
- 📖 Consultar ingredientes e instrucciones de preparación.
- ❤️ Guardar recetas favoritas.
- 🎲 Descubrir recetas aleatorias con el botón **Sorpréndeme**.
- 🌙 Cambiar entre tema claro y oscuro.
- 💾 Conservar favoritos y preferencias al cerrar la aplicación.
- 🔄 Mostrar estados de carga y errores de conexión.
- 🔁 Reintentar solicitudes cuando falla la API.

---

## 📸 Capturas de pantalla

Las capturas reales de la aplicación están en el PDF entregado en el Blackboard.

| Inicio | Detalle | Favoritos |
|:---:|:---:|:---:|
| Lista de recetas, buscador y categorías | Ingredientes e instrucciones | Recetas guardadas |

---

## ✅ Funcionalidades

- [x] Lista de recetas desde TheMealDB.
- [x] Búsqueda por nombre.
- [x] Filtros mediante categorías.
- [x] Pantalla de detalle.
- [x] Contador de ingredientes.
- [x] Favoritos con persistencia local.
- [x] Tema claro y oscuro.
- [x] Persistencia de preferencias.
- [x] Botón Sorpréndeme.
- [x] Indicador de carga.
- [x] Manejo de errores.
- [x] Botón Reintentar.
- [x] Notificaciones mediante SnackBar.
- [x] Tooltip en botones.
- [x] Logotipo en AppBar.

---

## 🛠️ Tecnologías utilizadas

| Tecnología | Descripción |
|:---|:---|
| Flutter | Framework de desarrollo móvil |
| Dart | Lenguaje de programación |
| TheMealDB | API REST de recetas |
| HTTP | Comunicación con la API |
| Future / async-await | Operaciones asíncronas |
| SharedPreferences | Almacenamiento local |
| Git | Control de versiones |
| GitHub | Repositorio y colaboración |
| GitHub Desktop | Gestión de commits |

---

## 🌐 API utilizada

La aplicación consume la API pública TheMealDB.

**URL base:**

https://www.themealdb.com/api/json/v1/1/

**Documentación oficial:**

https://www.themealdb.com/api.php

### Endpoints utilizados

| Funcionalidad | Endpoint |
|:---|:---|
| Buscar recetas | `search.php?s=` |
| Receta aleatoria | `random.php` |
| Consultar detalle | `lookup.php?i=` |

---

## 🚀 Instalación y ejecución

El proyecto Flutter se encuentra en la carpeta `recetario_jb/`.

### 1. Clonar el repositorio

```bash
git clone https://github.com/jebaque-ecotec/RecetarioJB.git
cd RecetarioJB/recetario_jb
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Ejecutar la aplicación

```bash
flutter run
```

### Requisitos

- Flutter SDK instalado.
- Dart SDK.
- Android Studio o Visual Studio Code.
- Emulador Android o dispositivo físico.
- Depuración USB habilitada si se utiliza un celular.

---

## 📂 Estructura del proyecto

```text
recetario_jb/
├── android/
├── assets/
│   └── icon/
├── ios/
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── receta.dart
│   │   └── receta_prueba.dart
│   │
│   ├── screens/
│   │   ├── detail_screen.dart
│   │   ├── favorites_screen.dart
│   │   └── home_screen.dart
│   │
│   ├── services/
│   │   ├── almacenamiento_services.dart
│   │   └── receta_service.dart
│   │
│   └── widgets/
│       ├── barra_busqueda.dart
│       ├── boton_sorprendeme.dart
│       ├── chips_categoria.dart
│       ├── lista_recetas.dart
│       ├── mensaje_error.dart
│       └── receta_card.dart
│
├── linux/
├── macos/
└── ...
```

### 📋 Descripción de archivos Dart

| Carpeta | Archivo | Función |
|:---|:---|:---|
| lib | `main.dart` | Inicio de la aplicación |
| models | `receta.dart` | Modelo de recetas |
| models | `receta_prueba.dart` | Modelo o datos de prueba |
| screens | `home_screen.dart` | Pantalla principal |
| screens | `detail_screen.dart` | Detalle de recetas |
| screens | `favorites_screen.dart` | Recetas favoritas |
| services | `receta_service.dart` | Comunicación con TheMealDB |
| services | `almacenamiento_services.dart` | Almacenamiento local |
| widgets | `barra_busqueda.dart` | Barra de búsqueda |
| widgets | `boton_sorprendeme.dart` | Botón de receta aleatoria |
| widgets | `chips_categoria.dart` | Filtros por categoría |
| widgets | `lista_recetas.dart` | Lista de recetas |
| widgets | `mensaje_error.dart` | Mensajes de error |
| widgets | `receta_card.dart` | Tarjeta de presentación de recetas |

---

## ⚙️ Funcionamiento de la aplicación

### 1. Consumo de la API

El archivo `receta_service.dart` realiza solicitudes HTTP GET a TheMealDB.

Los datos recibidos en formato JSON se convierten en objetos de tipo `Receta`.

La aplicación utiliza operaciones asíncronas para manejar:

- Carga de información.
- Visualización de resultados.
- Errores de conexión.

### 2. Botón Sorpréndeme

La función `_sorprendeme()` ubicada en `home_screen.dart` solicita una receta aleatoria mediante:

```text
random.php
```

Utiliza:

- `_buscandoAleatoria`: evita solicitudes repetidas.
- `_numeroPeticion`: ignora respuestas antiguas.

Cuando la solicitud es correcta, se abre `DetailScreen`.

Si ocurre un error, se muestra un `SnackBar`.

### 3. Persistencia local

Se utiliza `SharedPreferences` para almacenar:

- Recetas favoritas.
- Tema claro u oscuro.

Los datos permanecen guardados aunque se cierre la aplicación.

---

## 🤝 Colaboración

El repositorio cuenta con dos colaboradores aceptados.

| Colaborador | Usuario GitHub |
|:---|:---|
| Stalin Leon | Estalin34 |
| Juan Artos | jartoscuesta-boop |

---

## 🔀 Pull Requests recibidos

Durante la elaboración del informe se registraron dos Pull Requests.

| PR | Rama | Mejora |
|:---:|:---|:---|
| #1 | `feature/mejora-busqueda` | Logotipo en AppBar |
| #2 | `feature/mejora-interfaz` | Mejoras en detalle de recetas |

### Pull Request #1

**Archivo:**

`recetario_jb/lib/screens/home_screen.dart`

**Mejora:**

Incorporación de logotipo o insignia en el AppBar utilizando colores del ColorScheme.

### Pull Request #2

**Archivo:**

`recetario_jb/lib/screens/detail_screen.dart`

**Mejoras:**

- Contador de ingredientes.
- Tarjetas con bordes.
- Iconografía.
- Feedback mediante SnackBar.
- Tooltip en botones.

**Estado al momento del informe:** Open, pendientes de revisión y merge.

---

## 🔄 Rotación de mejoras

| Estudiante | Repositorio donde realizó mejoras |
|:---|:---|
| Jessy Baque Arcia | Stalin Leon |
| Juan Artos | Jessy Baque Arcia |
| Stalin Leon | Juan Artos |

---

## 👥 Equipo de trabajo

| Integrante | GitHub | Repositorio |
|:---|:---|:---|
| Jessy Baque Arcia | jebaque-ecotec | [RecetarioJB](https://github.com/jebaque-ecotec/RecetarioJB) |
| Juan Artos | jartoscuesta-boop | [Pokédex Flutter](https://github.com/jartoscuesta-boop/pokedex-flutter-ecotec) |
| Stalin Leon | Estalin34 | [IntegrativeActivity](https://github.com/Estalin34/IntegrativeActivityd1) |

---

## 🔗 Enlaces importantes

- 📂 **Repositorio:** [RecetarioJB](https://github.com/jebaque-ecotec/RecetarioJB)
- 📱 **APK:** `Recetario_JB.apk` (Releases)
- 🎥 **Video:** Pendiente / No aplica
- 🌐 **API:** [TheMealDB](https://www.themealdb.com/api.php)

---

## 📌 Estado del proyecto

✅ Aplicación funcional en la rama `main`.

✅ README personalizado.

✅ Integración con TheMealDB.

✅ Persistencia de favoritos y preferencias.

🔄 Pull Requests #1 y #2 pendientes de revisión al momento del informe.

---

### 🎓 Universidad ECOTEC

**Actividad Integradora**  
Programación para Dispositivos Móviles (Programación IV)

**Desarrollado por:** Jessy Baque Arcia

🍲 Hecho con Flutter + TheMealDB
