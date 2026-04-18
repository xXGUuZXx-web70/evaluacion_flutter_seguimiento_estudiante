import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/get_courses.dart';
import '../../domain/usecases/update_progress.dart';
import '../../data/repositories/course_repository_impl.dart';
import '../../data/datasources/local_datasource.dart';
import '../../../../core/database/database_helper.dart';

final dbProvider = Provider((ref) => DatabaseHelper());

final dataSourceProvider =
    Provider((ref) => LocalDataSource(ref.read(dbProvider)));

final repositoryProvider =
    Provider((ref) => CourseRepositoryImpl(ref.read(dataSourceProvider)));

final getCoursesProvider =
    Provider((ref) => GetCourses(ref.read(repositoryProvider)));

final updateProgressProvider =
    Provider((ref) => UpdateProgress(ref.read(repositoryProvider)));

final courseProvider =
    StateNotifierProvider<CourseNotifier, List<Course>>((ref) {
  return CourseNotifier(
    ref.read(getCoursesProvider),
    ref.read(updateProgressProvider),
  );
});

class CourseNotifier extends StateNotifier<List<Course>> {
  final GetCourses getCourses;
  final UpdateProgress updateProgress;

  CourseNotifier(this.getCourses, this.updateProgress) : super([]);

  Future<void> loadCourses() async {
    state = await getCourses();
  }

  Future<void> advance(int id, double progress) async {
    await updateProgress(id, progress);
    await loadCourses();
  }
}