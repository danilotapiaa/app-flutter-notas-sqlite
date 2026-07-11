# vista

## Propósito
Contener toda la interfaz de usuario (widgets de Flutter) de la aplicación: pantallas completas y widgets reutilizables que se muestran al usuario.

## Responsabilidades
- Construir los árboles de widgets (`build(BuildContext)`) de cada pantalla y componente visual.
- Capturar la interacción del usuario (toques, formularios, diálogos) y delegar las operaciones de datos a la capa `servicio/`.
- Mostrar el estado de las operaciones asíncronas (carga, error, datos, vacío) usando `FutureBuilder`/`StatefulWidget`.
- No debe contener lógica de acceso a datos (SQL) ni definir la estructura de las entidades — eso vive en `servicio/` y `modelo/` respectivamente.

## Arquitectura
Es la capa de **Vista** de la aplicación. Todas las clases aquí son `Widget`s de Flutter (`StatelessWidget` o `StatefulWidget`). Depende de `modelo/` (para tipar los datos que muestra) y de `servicio/` (para leer/escribir notas), pero ninguna otra capa depende de `vista/`.

**Nota de refactorización importante:** el archivo `note_widget.dart` vivía originalmente en una carpeta `Controlador/`, pero su contenido es un `StatelessWidget` (`NoteWidget`) que solo construye UI (una tarjeta visual para una nota) — no coordina lógica de negocio ni actúa como un controlador MVC real. Por eso se movió a `vista/`, que es su ubicación arquitectónica correcta, y la carpeta `Controlador/` (que quedó vacía) fue eliminada.

## Archivos
| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `caratula.dart` | Pantalla de portada/presentación (`Caratula`) con logo, nombre y nivel del estudiante. Puramente decorativa, sin datos dinámicos. | `package:flutter/material.dart` |
| `notes_screen.dart` | Pantalla principal de listado de notas (`NotesScreen`). Consulta todas las notas vía `DatabaseHelper.getAllNotes()`, las renderiza con `NoteWidget`, permite crear (FAB) y eliminar (long press + diálogo de confirmación) notas. | `modelo/note_modelo.dart`, `servicio/database_helper.dart`, `vista/note_widget.dart`, `vista/note_screen.dart` |
| `note_screen.dart` | Pantalla de formulario (`NoteScreen`) para crear o editar una nota, según si recibe un `Note` existente o `null`. Guarda vía `DatabaseHelper.crearNota`/`actualizarNota`. | `modelo/note_modelo.dart`, `servicio/database_helper.dart` |
| `note_widget.dart` | Widget reutilizable (`NoteWidget`) que renderiza la tarjeta visual de una nota individual dentro del listado. Recibe callbacks `onTap`/`onLongPress`. | `modelo/note_modelo.dart` |

## Flujo de funcionamiento
1. `main.dart` monta `MainScreen`, que alterna entre `Caratula` y `NotesScreen` mediante una barra de navegación inferior.
2. `NotesScreen` pide la lista de notas a `DatabaseHelper.getAllNotes()` y, por cada nota, dibuja un `NoteWidget`.
3. Al tocar una nota (`onTap`), se navega a `NoteScreen` pasando la nota existente (modo edición); al tocar el botón `+`, se navega a `NoteScreen` sin nota (modo creación).
4. Al mantener presionada una nota (`onLongPress`), se muestra un diálogo de confirmación y, si se acepta, se llama a `DatabaseHelper.eliminarNota`.
5. `NoteScreen` guarda los cambios llamando a `DatabaseHelper.crearNota` o `actualizarNota` según corresponda, y regresa (`Navigator.pop`) a `NotesScreen`, que refresca su estado.

## Dependencias
- `lib/modelo/note_modelo.dart`
- `lib/servicio/database_helper.dart`
- `package:flutter/material.dart`

## Dependientes
- `lib/main.dart` (usa `Caratula` y `NotesScreen`)

## Clases y funciones principales
- `class Caratula extends StatelessWidget`: portada informativa estática.
- `class NotesScreen extends StatefulWidget` / `_NotesScreenState`: listado y gestión (crear/eliminar) de notas.
- `class NoteScreen extends StatelessWidget`: formulario de creación/edición de una nota.
- `class NoteWidget extends StatelessWidget`: tarjeta visual de una nota individual.

## Patrones utilizados
- **FutureBuilder** para manejar estados de carga/error/datos de una operación asíncrona (`getAllNotes`).
- **Composición de widgets**: pantallas grandes compuestas de widgets más pequeños y reutilizables (`NoteWidget`).
- **Navegación imperativa** con `Navigator.push`/`Navigator.pop` y `MaterialPageRoute`.

## Posibles mejoras
- Extraer los diálogos de confirmación (`AlertDialog` en `notes_screen.dart`) a un widget propio para reducir el tamaño del `build()`.
- Reemplazar los `withOpacity(...)` (marcados como `deprecated_member_use` por `flutter analyze`) por `withValues(alpha: ...)`.
- Usar `super.key` en vez de `Key? key` + `super(key: key)` en los constructores (sugerido por el linter `use_super_parameters`).
- Revisar los usos de `BuildContext` después de un `await` sin verificar `mounted` (avisos `use_build_context_synchronously` en `note_screen.dart` y `notes_screen.dart`).
- Introducir gestión de estado más robusta (Provider/Riverpod/Bloc) en vez de `setState` puro, si la app crece.

## Notas técnicas
- El nombre de archivo original `Caratula.dart` (con mayúscula inicial) fue renombrado a `caratula.dart` para seguir la convención `lowercase_with_underscores` de Dart para nombres de archivo. La clase pública sigue llamándose `Caratula` (los nombres de clase sí usan `UpperCamelCase`, eso no cambia).
- En Windows, el sistema de archivos es insensible a mayúsculas/minúsculas, por lo que el import previo `Vista/caratula.dart` (minúscula) coincidía "por accidente" con el archivo real `Caratula.dart`; en sistemas sensibles a mayúsculas (Linux/macOS, y por tanto en CI) esto habría fallado. La unificación a minúsculas en carpeta y archivo elimina este riesgo latente.
