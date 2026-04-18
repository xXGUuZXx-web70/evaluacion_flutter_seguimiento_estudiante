import '../entities/course.dart';

abstract class CourseRepository {
  Future<List<Course>> getCourses();
  Future<Course?> getCourseById(String id);
  Future<void> updateCourseProgress(String id, double newProgress);
}
