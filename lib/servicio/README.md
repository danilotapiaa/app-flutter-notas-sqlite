# servicio

## Propósito
Encapsular todo el acceso a la base de datos local SQLite (a través del paquete `sqflite`), exponiendo una API sencilla de operaciones CRUD para la entidad `Note`.

## Responsabilidades
- Abrir/crear la base de datos y su esquema (tabla `Note`).
- Ejecutar las operaciones de creación, actualización, eliminación y consulta de notas.
- Traducir entre el modelo `Note` (capa `modelo/`) y las filas/maps que usa `sqflite`.
- Ocultar los detalles de SQL y del paquete `sqflite` del resto de la aplicación (la capa Vista nunca ejecuta SQL directamente).

## Arquitectura
Corresponde a la capa de **Servicio / acceso a datos** (equivalente a un "Repository" o "DAO" en otras arquitecturas). Depende únicamente de `modelo/` (para el tipo `Note`) y de paquetes externos (`sqflite`, `path`). No depende de Flutter UI ni de la capa Vista, por lo que podría reutilizarse en un contexto sin interfaz gráfica.

## Archivos
| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `database_helper.dart` | Clase `DatabaseHelper` con métodos estáticos para abrir la BD y hacer CRUD sobre la tabla `Note`. | `package:sqflite/sqflite.dart`, `package:path/path.dart`, `modelo/note_modelo.dart` |

## Flujo de funcionamiento
1. Cada operación pública (`crearNota`, `actualizarNota`, `eliminarNota`, `getAllNotes`) llama primero a `_getDB()`, que abre (o crea si no existe) la base de datos `Desarrollo.db` y, en `onCreate`, ejecuta el `CREATE TABLE`.
2. `crearNota`/`actualizarNota` reciben un `Note`, lo convierten con `toJson()` y lo insertan/actualizan vía `sqflite`.
3. `eliminarNota` borra la fila cuyo `id` coincide con el de la nota recibida.
4. `getAllNotes` consulta todas las filas de la tabla `Note` y las convierte de vuelta a una `List<Note>` con `Note.fromJson`.

## Dependencias
- `lib/modelo/note_modelo.dart` (tipo `Note`)
- Paquete `sqflite` (declarado en `pubspec.yaml`)
- Paquete `path` (usado pero **no declarado explícitamente** en `pubspec.yaml` — ver "Notas técnicas")

## Dependientes
- `lib/vista/note_screen.dart` (crear/actualizar notas)
- `lib/vista/notes_screen.dart` (listar y eliminar notas)

## Clases y funciones principales
- `class DatabaseHelper`
  - `static Future<Database> _getDB()`: abre/crea la base de datos y la tabla `Note`.
  - `static Future<int> crearNota(Note nota)`: inserta una nota (con reemplazo en conflicto).
  - `static Future<int> actualizarNota(Note nota)`: actualiza una nota existente por `id`.
  - `static Future<int> eliminarNota(Note nota)`: elimina una nota por `id`.
  - `static Future<List<Note>?> getAllNotes()`: retorna todas las notas, o `null` si no hay ninguna.

## Patrones utilizados
- **Repository/DAO** simplificado con métodos estáticos (no hay instancia ni inyección de dependencias).
- **Singleton implícito de conexión**: cada llamada reabre la base de datos vía `openDatabase` (sqflite cachea internamente por path, por lo que es seguro pero no óptimo).

## Posibles mejoras
- Declarar explícitamente la dependencia `path` en `pubspec.yaml` (actualmente se usa pero no aparece como dependencia directa; funciona porque es dependencia transitiva de `sqflite`, lo cual generó el aviso `depend_on_referenced_packages` en `flutter analyze`).
- Cachear la instancia de `Database` en una variable estática en vez de abrirla en cada operación.
- Reemplazar los métodos `static` por una clase instanciable (mejor para testing con mocks/inyección de dependencias).
- Envolver los métodos en manejo de errores explícito (try/catch) y loggear fallos.
- Considerar migraciones de esquema (`onUpgrade`) si la tabla cambia en el futuro.

## Notas técnicas
- El nombre del archivo de base de datos es `Desarrollo.db`, ubicado en el path que retorna `getDatabasesPath()` (ruta estándar de la plataforma para bases de datos de la app).
- `getAllNotes()` retorna `null` en vez de una lista vacía cuando no hay notas; la capa Vista debe manejar ambos casos (`null` y lista vacía) — ver `notes_screen.dart`.
