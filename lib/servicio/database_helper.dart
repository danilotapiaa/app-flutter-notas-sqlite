
import 'package:laboratorio1u3/modelo/note_modelo.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper{

  static const int _version =1;
  static const String _dbName = "Desarrollo.db";


 static Future<Database> _getDB() async {
    return openDatabase(join(await getDatabasesPath(), _dbName),
        onCreate: (db, version) async => await db.execute(
            "CREATE TABLE Note(id INTEGER PRIMARY KEY,"+
            " title TEXT NOT NULL,description TEXT NOT NULL);"),
        version: _version);
  }

  static Future<int> crearNota(Note nota) async{
    final db = await _getDB();
    return await db.insert("Note", nota.toJson(),
    conflictAlgorithm: ConflictAlgorithm.replace);
  }

static Future<int> actualizarNota(Note nota) async{
  
    final db = await _getDB();
    return await db.update("Note", nota.toJson(),
    where: 'id = ?',
    whereArgs: [nota.id],
    conflictAlgorithm: ConflictAlgorithm.replace);
  }

static Future<int> eliminarNota(Note nota) async{
    final db = await _getDB();
    return await db.delete("Note",
    where: 'id = ?',
    whereArgs: [nota.id]
    );
  }

  static Future<List<Note>?> getAllNotes() async {
    final db = await _getDB();

    final List<Map<String, dynamic>> maps = await db.query("Note");

    if (maps.isEmpty) {
      return null;
    }

    return List.generate(maps.length, (index) => Note.fromJson(maps[index]));
  }










}