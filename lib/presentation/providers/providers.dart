import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_database.dart';
import '../../data/repositories/course_repository_impl.dart';
import '../../data/repositories/web_course_repository_impl.dart';
import '../../domain/repositories/course_repository.dart';
import '../../domain/usecases/course_usecases.dart';
import '../../domain/entities/course.dart';

final localDatabaseProvider = Provider<LocalDatabase>((ref) {
  return LocalDatabase.instance;
});

final courseRepositoryProvider = Provider<CourseRepository>((ref) {
  if (kIsWeb) {
    return WebCourseRepositoryImpl();
  }
  final db = ref.watch(localDatabaseProvider);
  return CourseRepositoryImpl(db);
});

final getCoursesUseCaseProvider = Provider<GetCoursesUseCase>((ref) {
  final repository = ref.watch(courseRepositoryProvider);
  return GetCoursesUseCase(repository);
});

final updateCourseProgressUseCaseProvider = Provider<UpdateCourseProgressUseCase>((ref) {
  final repository = ref.watch(courseRepositoryProvider);
  return UpdateCourseProgressUseCase(repository);
});

final courseFilterProvider = StateProvider<String>((ref) => 'Todos');

final courseListProvider = StateNotifierProvider<CourseListNotifier, AsyncValue<List<Course>>>((ref) {
  final getCourses = ref.watch(getCoursesUseCaseProvider);
  final updateProgress = ref.watch(updateCourseProgressUseCaseProvider);
  return CourseListNotifier(getCourses, updateProgress);
});

final filteredCoursesProvider = Provider<AsyncValue<List<Course>>>((ref) {
  final filter = ref.watch(courseFilterProvider);
  final coursesAsync = ref.watch(courseListProvider);

  return coursesAsync.whenData((courses) {
    if (filter == 'Todos') return courses;
    return courses.where((course) => course.status == filter).toList();
  });
});

class CourseListNotifier extends StateNotifier<AsyncValue<List<Course>>> {
  final GetCoursesUseCase getCourses;
  final UpdateCourseProgressUseCase updateProgress;

  CourseListNotifier(this.getCourses, this.updateProgress) : super(const AsyncLoading()) {
    fetchCourses();
  }

  Future<void> fetchCourses() async {
    try {
      state = const AsyncLoading();
      final courses = await getCourses();
      state = AsyncData(courses);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

  Future<void> addProgress(String id, double additionalProgress) async {
    if (state is AsyncData<List<Course>>) {
      final currentList = (state as AsyncData<List<Course>>).value;
      final courseIndex = currentList.indexWhere((c) => c.id == id);

      if (courseIndex != -1) {
        final course = currentList[courseIndex];
        final currentProgress = course.progressPercentage;
        double newProgress = currentProgress + additionalProgress;

        if (newProgress > 100.0) newProgress = 100.0;

        await updateProgress(id, newProgress);

        final updatedList = currentList.map((c) {
          if (c.id == id) {
            return c.copyWith(
              progressPercentage: newProgress,
              status: newProgress >= 100.0 ? 'Completado' : 'En progreso',
            );
          }
          return c;
        }).toList();

        state = AsyncData(updatedList);
      }
    }
  }

  Future<void> simulateProgress() async {
    if (state is! AsyncData<List<Course>>) return;

    final currentList = (state as AsyncData<List<Course>>).value;
    final unfinishedCourses = currentList.where((course) => course.progressPercentage < 100.0).toList();

    for (final course in unfinishedCourses) {
      final nextProgress = (course.progressPercentage + 10.0).clamp(0.0, 100.0);
      await updateProgress(course.id, nextProgress);

      final updatedList = state.value!.map((c) {
        if (c.id == course.id) {
          return c.copyWith(
            progressPercentage: nextProgress,
            status: nextProgress >= 100.0 ? 'Completado' : 'En progreso',
          );
        }
        return c;
      }).toList();

      state = AsyncData(updatedList);
      await Future.delayed(const Duration(milliseconds: 600));
    }
  }
}
