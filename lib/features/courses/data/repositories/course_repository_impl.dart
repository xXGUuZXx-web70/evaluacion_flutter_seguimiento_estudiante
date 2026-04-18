import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/local_datasource.dart';
import '../models/course_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final LocalDataSource dataSource;

  CourseRepositoryImpl(this.dataSource);

  @override
  Future<List<Course>> getCourses() async {
    final data = await dataSource.getCourses();
    return data.map((e) => CourseModel.fromMap(e)).toList();
  }

  @override
  Future<void> updateProgress(int id, double progress) async {
    await dataSource.updateProgress(id, progress);
  }
}