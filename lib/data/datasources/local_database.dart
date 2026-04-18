import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/course_model.dart';

class LocalDatabase {
  static final LocalDatabase instance = LocalDatabase._init();
  static Database? _database;

  LocalDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('courses.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
CREATE TABLE courses (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  status TEXT NOT NULL,
  progressPercentage REAL NOT NULL
)
''');
    
    // Seed basic data
    final courses = [
      const CourseModel(id: '1', name: 'Flutter Básico', description: 'Aprende los fundamentos de Flutter', status: 'En progreso', progressPercentage: 30.0),
      const CourseModel(id: '2', name: 'Clean Architecture', description: 'Estructurando aplicaciones escalables', status: 'Inscrito', progressPercentage: 0.0),
      const CourseModel(id: '3', name: 'Riverpod Avanzado', description: 'Gestión de estado profesional y pruebas', status: 'Completado', progressPercentage: 100.0),
      const CourseModel(id: '4', name: 'UI Animaciones', description: 'Crea vistas dinámicas de alto nivel', status: 'Inscrito', progressPercentage: 0.0),
    ];

    for (var course in courses) {
      await db.insert('courses', course.toMap());
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
