import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';

class CourseDetailScreen extends ConsumerWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesState = ref.watch(courseListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Curso'),
      ),
      body: coursesState.when(
        data: (courses) {
          final courseIndex = courses.indexWhere((c) => c.id == courseId);
          if (courseIndex == -1) {
            return const Center(child: Text('No se encontró el curso.'));
          }

          final course = courses[courseIndex];

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.name,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      course.progressPercentage == 100.0 ? Icons.verified : Icons.info_outline,
                      color: course.progressPercentage == 100.0 ? Colors.green : Colors.orangeAccent,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      course.status,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: course.progressPercentage == 100.0 ? Colors.green : Colors.orangeAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  "Descripción",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  course.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 48),
                Text(
                  "Avance del curso",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progreso actual:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      '${course.progressPercentage.toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: course.progressPercentage == 100.0 ? Colors.green : Colors.blueAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: course.progressPercentage / 100.0),
                  duration: const Duration(milliseconds: 500),
                  builder: (context, value, _) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 12,
                      borderRadius: BorderRadius.circular(6),
                      backgroundColor: Colors.grey[800],
                      color: course.progressPercentage == 100.0 ? Colors.green : Colors.blueAccent,
                    );
                  },
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: course.progressPercentage < 100.0
                        ? () async {
                            await ref.read(courseListProvider.notifier).addProgress(course.id, 10.0);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Progreso de ${course.name} actualizado.'),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        : null,
                    icon: const Icon(Icons.add_task),
                    label: const Text('Completar 10% del módulo'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
