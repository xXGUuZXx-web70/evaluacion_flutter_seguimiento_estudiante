import '../entities/course.dart';
import '../repositories/course_repository.dart';

class GetCoursesUseCase {
  final CourseRepository repository;

  GetCoursesUseCase(this.repository);

  Future<List<Course>> call() async {
    return await repository.getCourses();
  }
}

class GetCourseDetailUseCase {
  final CourseRepository repository;

  GetCourseDetailUseCase(this.repository);

  Future<Course?> call(String id) async {
    return await repository.getCourseById(id);
  }
}

class UpdateCourseProgressUseCase {
  final CourseRepository repository;

  UpdateCourseProgressUseCase(this.repository);

  Future<void> call(String id, double progress) async {
    return await repository.updateCourseProgress(id, progress);
  }
}
