import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await openDatabase(
      join(await getDatabasesPath(), 'courses.db'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE courses(
            id INTEGER PRIMARY KEY,
            title TEXT,
            description TEXT,
            progress REAL
          )
        ''');

        // Datos iniciales
        await db.insert('courses', {
          'id': 1,
          'title': 'Flutter Básico',
          'description': 'Aprende Flutter desde cero',
          'progress': 0.3,
        });

        await db.insert('courses', {
          'id': 2,
          'title': 'Dart Avanzado',
          'description': 'Domina Dart',
          'progress': 0.6,
        });
      },
      version: 1,
    );

    return _database!;
  }
}