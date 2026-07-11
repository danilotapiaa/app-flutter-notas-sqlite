# modelo

## Propósito
Contener las clases de datos (POJOs/POCOs de Dart) que representan las entidades del dominio de la aplicación, sin ninguna lógica de UI ni de acceso a datos.

## Responsabilidades
- Definir la estructura de los datos que maneja la app (en este caso, una nota: `id`, `title`, `description`).
- Proveer serialización/deserialización desde y hacia `Map<String, dynamic>` (usada por `sqflite`, que trabaja con mapas).
- Ser inmutable (clase `const`) para evitar mutaciones accidentales del estado.

## Arquitectura
Esta carpeta corresponde a la capa **Modelo** de un patrón inspirado en MVC. No depende de Flutter (`material.dart`) ni de ninguna otra capa; es la capa más "pura" del proyecto y puede ser importada por Vista y Servicio sin generar dependencias circulares.

## Archivos
| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `note_modelo.dart` | Define la clase `Note`, con constructor const, `fromJson` y `toJson`. | Ninguna (Dart puro) |

## Flujo de funcionamiento
1. `servicio/database_helper.dart` recibe/retorna instancias de `Note` y usa `toJson()`/`fromJson()` para hablar con la base de datos SQLite.
2. `vista/note_screen.dart` construye un `Note` nuevo a partir de los campos de texto ingresados por el usuario y lo pasa al servicio.
3. `vista/notes_screen.dart` y `vista/note_widget.dart` reciben instancias de `Note` para mostrarlas en pantalla.

## Dependencias
Ninguna dependencia externa ni de otras capas del proyecto.

## Dependientes
- `lib/servicio/database_helper.dart`
- `lib/vista/note_screen.dart`
- `lib/vista/note_widget.dart`
- `lib/vista/notes_screen.dart`

## Clases y funciones principales
- `class Note`: entidad con `id` (nullable, autogenerado por SQLite), `title`, `description`.
  - `factory Note.fromJson(Map<String, dynamic> json)`: crea una `Note` desde un mapa (fila de la base de datos).
  - `Map<String, dynamic> toJson()`: convierte la `Note` en un mapa para insertar/actualizar en la base de datos.

## Patrones utilizados
- **Value Object / Modelo de datos inmutable**: todos los campos son `final`, no hay setters.
- **Serialización manual** vía `fromJson`/`toJson` (patrón común en apps Flutter simples sin `json_serializable`).

## Posibles mejoras
- Agregar `copyWith()` para crear copias modificadas sin mutar la instancia original.
- Agregar validaciones (por ejemplo, que `title` no esté vacío) directamente en el constructor o con un método `validate()`.
- Considerar usar `equatable` o sobrescribir `==`/`hashCode` para comparar notas por valor.
- Documentar con comentarios `///` cada campo y método público.

## Notas técnicas
- El campo `id` es `int?` porque al crear una nota nueva aún no existe un id asignado por SQLite (se autogenera con `INTEGER PRIMARY KEY`).
- No importa `package:flutter/material.dart`, lo cual es correcto: el modelo debe ser independiente del framework de UI.
