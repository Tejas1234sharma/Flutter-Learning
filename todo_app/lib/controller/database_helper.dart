import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'package:todo_app/model/task.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'todo.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tasks(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            isDone INTEGER,
            date TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertTask(Task task) async {
    final dbClient = await database;

    return await dbClient.insert(
      'tasks',
      task.toMap(),
    );
  }

  Future<List<Task>> getTasks() async {
    final dbClient = await database;

    final List<Map<String, dynamic>> maps = await dbClient.query('tasks');

    return List.generate(maps.length, (i) {
      return Task.fromMap(maps[i]);
    });
  }

  Future<int> updateTask(Task task) async {
    final dbClient = await database;

    return await dbClient.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final dbClient = await database;

    return await dbClient.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}