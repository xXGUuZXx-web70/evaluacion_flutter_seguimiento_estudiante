import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/local_database.dart';
import '../models/course_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final LocalDatabase localDatabase;

  CourseRepositoryImpl(this.localDatabase);

  @override
  Future<List<Course>> getCourses() async {
    final db = await localDatabase.database;
    final result = await db.query('courses');
    return result.map((map) => CourseModel.fromMap(map)).toList();
  }

  @override
  Future<Course?> getCourseById(String id) async {
    final db = await localDatabase.database;
    final result = await db.query(
      'courses',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return CourseModel.fromMap(result.first);
    }
    return null;
  }

  @override
  Future<void> updateCourseProgress(String id, double newProgress) async {
    final db = await localDatabase.database;
    
    String newStatus = 'En progreso';
    if (newProgress >= 100.0) {
      newStatus = 'Completado';
      newProgress = 100.0;
    }

    await db.update(
      'courses',
      {'progressPercentage': newProgress, 'status': newStatus},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
