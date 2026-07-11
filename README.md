# app-flutter-notas-sqlite

Aplicación móvil Flutter de notas de texto con persistencia local usando **SQLite** (vía el paquete `sqflite`). Proyecto de laboratorio universitario (Laboratorio I — Implementación de base de datos nativa SQLite).

## Stack

- **Flutter** 3.x / **Dart** ^3.10.1
- **sqflite** ^2.4.2 — base de datos SQLite embebida (sin backend externo)
- **path** — resolución de rutas del archivo de base de datos
- Arquitectura por capas: `modelo/` (entidades), `servicio/` (acceso a datos), `vista/` (UI)

## Cómo ejecutar

Requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado y un emulador/dispositivo (Android, iOS, o desktop) configurado.

```bash
flutter pub get
flutter run
```

No requiere configuración adicional ni credenciales: la base de datos (`Desarrollo.db`) se crea automáticamente de forma local en el dispositivo la primera vez que se ejecuta la app.

Para verificar el análisis estático del código:

```bash
flutter analyze
```

## Estado actual

- `flutter analyze` corre **sin errores** (0 errores). Solo quedan avisos `info` preexistentes de estilo/lint (uso deprecado de `withOpacity`, sugerencia de `super.key`, avisos de `BuildContext` tras `await` sin `mounted` check) — ver detalle y ubicaciones en la sección de mejoras futuras más abajo y en los `README.md` de cada carpeta de `lib/`.
- No se detectaron credenciales, tokens ni secretos hardcodeados en el código (esperable: es una app 100% local sin backend externo).
- Funcionalidad: crear, listar, editar y eliminar notas (CRUD completo) sobre una tabla SQLite local.

## Estructura del repositorio

Árbol resumido (se omiten `android/`, `ios/`, `.dart_tool/`, `build/` y archivos de configuración estándar de Flutter/Dart):

```
app-flutter-notas-sqlite/
├── README.md
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
├── lib/
│   ├── main.dart
│   ├── modelo/
│   │   ├── README.md
│   │   └── note_modelo.dart
│   ├── servicio/
│   │   ├── README.md
│   │   └── database_helper.dart
│   └── vista/
│       ├── README.md
│       ├── caratula.dart
│       ├── note_screen.dart
│       ├── note_widget.dart
│       └── notes_screen.dart
└── test/
    └── widget_test.dart
```

### Explicación de la estructura final

El proyecto sigue una separación de responsabilidades en tres capas, con nombres de carpeta en español y en minúsculas (`snake_case`), consistente con la convención estándar de Dart para archivos y directorios:

- **`lib/modelo/`**: entidades de datos puras (sin Flutter, sin SQL). Actualmente solo `Note`.
- **`lib/servicio/`**: acceso a datos (SQLite vía `sqflite`). Actualmente solo `DatabaseHelper`.
- **`lib/vista/`**: toda la interfaz de usuario — pantallas (`Caratula`, `NotesScreen`, `NoteScreen`) y widgets reutilizables (`NoteWidget`).

Cada carpeta relevante bajo `lib/` incluye su propio `README.md` con el detalle de propósito, responsabilidades, archivos, flujo, dependencias/dependientes, patrones y mejoras sugeridas.

No existe una capa "Controlador" separada: la única clase que vivía en `Controlador/` (`NoteWidget`) resultó ser, tras revisar su código, un widget de presentación puro (construye UI con `InkWell`/`Container`/`Text`, sin lógica de negocio ni coordinación de datos), por lo que se reclasificó como parte de `vista/` en vez de mantener una carpeta "Controlador" vacía de contenido real.

### Tabla de cambios de nombre

| Original | Nuevo | Motivo |
|---|---|---|
| `lib/Modelo/` | `lib/modelo/` | Unificar nombres de carpeta a minúsculas `snake_case`, consistente con la convención estándar de Dart. |
| `lib/Servicio/` | `lib/servicio/` | Ídem. |
| `lib/Vista/` | `lib/vista/` | Ídem. |
| `lib/Vista/Caratula.dart` | `lib/vista/caratula.dart` | Los archivos Dart deben nombrarse en minúsculas `snake_case`; el nombre de la clase pública (`Caratula`) no cambia. |
| `lib/Controlador/note_widget.dart` | `lib/vista/note_widget.dart` | El archivo contiene un `StatelessWidget` que construye UI (una tarjeta de nota), no un controlador MVC. Se reubicó en `vista/`, su capa arquitectónica real, y se eliminó la carpeta `Controlador/` (quedó vacía). |
| `import '.../Modelo/note_modelo.dart'` (y equivalentes para `Servicio/`, `Vista/`, `Controlador/`) | `import '.../modelo/note_modelo.dart'` (etc., todo en minúsculas) | Actualización de todos los imports afectados por los renombramientos anteriores. |

### Carpetas creadas/eliminadas

- **Creadas**: `lib/modelo/`, `lib/servicio/`, `lib/vista/` (renombres en minúsculas de las carpetas previas).
- **Eliminadas**: `lib/Modelo/`, `lib/Servicio/`, `lib/Vista/` (con mayúscula inicial) y `lib/Controlador/` (quedó vacía tras mover `note_widget.dart` a `vista/`, y se eliminó).

### Archivos movidos

| Archivo | Desde | Hacia |
|---|---|---|
| `note_modelo.dart` | `lib/Modelo/` | `lib/modelo/` |
| `database_helper.dart` | `lib/Servicio/` | `lib/servicio/` |
| `caratula.dart` (antes `Caratula.dart`) | `lib/Vista/` | `lib/vista/` |
| `note_screen.dart` | `lib/Vista/` | `lib/vista/` |
| `notes_screen.dart` | `lib/Vista/` | `lib/vista/` |
| `note_widget.dart` | `lib/Controlador/` | `lib/vista/` |

### Mejoras arquitectónicas realizadas

- Todas las carpetas de `lib/` ahora siguen la convención Dart de nombres en minúsculas.
- Se eliminó una capa "Controlador" que no correspondía a ningún patrón MVC real (solo contenía un widget de vista mal ubicado), evitando confusión arquitectónica futura.
- Se corrigió un riesgo latente de portabilidad: el import `Vista/caratula.dart` (minúscula) apuntaba, en un sistema de archivos insensible a mayúsculas como Windows, al archivo real `Caratula.dart`; en sistemas sensibles a mayúsculas (Linux/macOS/CI) esto habría causado un error de compilación. Ahora archivo e import coinciden exactamente.
- Se documentó cada capa (`modelo/`, `servicio/`, `vista/`) con un `README.md` propio, dejando explícita su responsabilidad, sus dependencias/dependientes y mejoras pendientes.
- Se verificó (`flutter analyze`) que no quedó ningún import roto tras los renombramientos: los únicos hallazgos son avisos de estilo/lint preexistentes (`withOpacity` deprecado, sugerencias de `super parameters`, un aviso de `BuildContext` a través de gaps async, y la dependencia transitiva `path` no declarada explícitamente en `pubspec.yaml`), ninguno relacionado con la reorganización de carpetas.
- No se encontró código muerto, archivos sin uso ni carpetas vacías tras la reorganización (se verificó con búsqueda exhaustiva de cada nombre de carpeta/archivo antiguo en `lib/` y `test/`).
- Revisión de seguridad: no se encontraron credenciales, API keys, tokens ni contraseñas hardcodeadas en el código (proyecto sin backend externo).

## Tareas futuras sugeridas

- Declarar explícitamente el paquete `path` como dependencia directa en `pubspec.yaml` (actualmente llega de forma transitiva vía `sqflite`).
- Reemplazar los usos deprecados de `withOpacity(...)` por `withValues(alpha: ...)` en `vista/caratula.dart`, `vista/note_screen.dart`, `vista/note_widget.dart` y `vista/notes_screen.dart`.
- Adoptar `super.key` en los constructores de widgets en vez del patrón `Key? key, ... : super(key: key)`.
- Revisar los usos de `BuildContext` tras `await` sin `mounted` check, señalados por el linter en `note_screen.dart` y `notes_screen.dart`.
- Considerar una gestión de estado más escalable (Provider/Riverpod/Bloc) si la app crece más allá de un CRUD simple.
- Eliminar del `lib/main.dart` la clase `MyHomePage` (plantilla de contador por defecto de Flutter, no utilizada por `MyApp`/`MainScreen`) si se confirma que no se usa en ningún flujo ni test — actualmente no está referenciada por ningún otro archivo salvo su propia definición.
- Actualizar `test/widget_test.dart`, que aún es la plantilla por defecto de Flutter (prueba un contador que ya no existe en la pantalla principal) y no cubre el flujo real de notas.

## Licencia y autor

- **Autor**: _(placeholder — completar con el nombre del autor)_
- **Licencia**: _(placeholder — este proyecto no define una licencia explícita; añadir un archivo `LICENSE` si se desea publicar formalmente, por ejemplo MIT)_
