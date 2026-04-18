import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../models/course_model.dart';

class WebCourseRepositoryImpl implements CourseRepository {
  final List<CourseModel> _mockCourses = [
    const CourseModel(id: '1', name: 'Flutter Básico', description: 'Aprende los fundamentos de Flutter para construir interfaces.', status: 'En progreso', progressPercentage: 30.0),
    const CourseModel(id: '2', name: 'Clean Architecture', description: 'Estructurando aplicaciones escalables de nivel empresarial.', status: 'Inscrito', progressPercentage: 0.0),
    const CourseModel(id: '3', name: 'Riverpod Avanzado', description: 'Gestión de estado profesional y testing integrado.', status: 'Completado', progressPercentage: 100.0),
    const CourseModel(id: '4', name: 'UI Animaciones', description: 'Crea vistas dinámicas, estéticas y fluidas.', status: 'Inscrito', progressPercentage: 0.0),
  ];

  @override
  Future<List<Course>> getCourses() async {
    // Simulando pequeño delay de red
    await Future.delayed(const Duration(milliseconds: 300));
    return List<Course>.from(_mockCourses);
  }

  @override
  Future<Course?> getCourseById(String id) async {
    try {
      return _mockCourses.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> updateCourseProgress(String id, double newProgress) async {
    final index = _mockCourses.indexWhere((c) => c.id == id);
    if (index != -1) {
      String newStatus = 'En progreso';
      if (newProgress >= 100.0) {
        newStatus = 'Completado';
        newProgress = 100.0;
      }
      _mockCourses[index] = CourseModel(
        id: _mockCourses[index].id,
        name: _mockCourses[index].name,
        description: _mockCourses[index].description,
        status: newStatus,
        progressPercentage: newProgress,
      );
    }
  }
}
