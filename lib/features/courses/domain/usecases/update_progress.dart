import '../repositories/course_repository.dart';

class UpdateProgress {
  final CourseRepository repository;

  UpdateProgress(this.repository);

  Future<void> call(int id, double progress) async {
    await repository.updateProgress(id, progress);
  }
}