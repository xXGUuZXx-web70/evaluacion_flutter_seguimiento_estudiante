import 'package:sqflite/sqflite.dart';
import '../../../../core/database/database_helper.dart';

class LocalDataSource {
  final DatabaseHelper dbHelper;

  LocalDataSource(this.dbHelper);

  Future<List<Map<String, dynamic>>> getCourses() async {
    final db = await dbHelper.database;
    return await db.query('courses');
  }

  Future<void> updateProgress(int id, double progress) async {
    final db = await dbHelper.database;
    await db.update(
      'courses',
      {'progress': progress},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}