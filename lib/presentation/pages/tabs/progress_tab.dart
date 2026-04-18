import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class ProgressTab extends ConsumerWidget {
  const ProgressTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesState = ref.watch(courseListProvider);

    return coursesState.when(
      data: (courses) {
        if (courses.isEmpty) {
          return const Center(child: Text("No hay datos de progreso."));
        }

        double totalProgress = 0;
        int enrolledCourses = courses.length;

        for (var course in courses) {
          totalProgress += course.progressPercentage;
        }

        double averageProgress = totalProgress / enrolledCourses;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                "Progreso General",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                width: 200,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: averageProgress / 100.0),
                  duration: const Duration(seconds: 1),
                  builder: (context, value, _) {
                    return CircularProgressIndicator(
                      value: value,
                      strokeWidth: 18,
                      backgroundColor: Colors.grey[800],
                      color: value == 1.0 ? Colors.green : Colors.blueAccent,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "${averageProgress.toStringAsFixed(1)}%",
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: averageProgress == 100.0 ? Colors.green : Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ref.read(courseListProvider.notifier).simulateProgress();
                      },
                      icon: const Icon(Icons.play_circle_fill),
                      label: const Text('Simular avance'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ref.read(courseListProvider.notifier).fetchCourses();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Actualizar'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        leading: Icon(
                          course.progressPercentage == 100.0 ? Icons.verified : Icons.trending_up,
                          color: course.progressPercentage == 100.0 ? Colors.green : Colors.blueAccent,
                        ),
                        title: Text(course.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(course.status),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: course.progressPercentage / 100.0,
                              minHeight: 8,
                              backgroundColor: Colors.grey[800],
                              color: course.progressPercentage == 100.0 ? Colors.green : Colors.blueAccent,
                            ),
                          ],
                        ),
                        trailing: Text('${course.progressPercentage.toStringAsFixed(0)}%'),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, stack) => Center(child: Text("Error: ${e.toString()}")),
    );
  }
}
