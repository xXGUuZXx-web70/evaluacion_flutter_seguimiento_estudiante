import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../widgets/course_card.dart';
import '../course_detail_screen.dart';

class CoursesTab extends ConsumerWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredCoursesState = ref.watch(filteredCoursesProvider);
    final currentFilter = ref.watch(courseFilterProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Cursos disponibles',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh),
                tooltip: 'Actualizar cursos',
                onPressed: () {
                  ref.read(courseListProvider.notifier).fetchCourses();
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Todos', 'Inscrito', 'En progreso', 'Completado'].map((status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(status),
                    selected: currentFilter == status,
                    onSelected: (selected) {
                      if (selected) {
                        ref.read(courseFilterProvider.notifier).state = status;
                      }
                    },
                    selectedColor: Colors.deepPurpleAccent.withOpacity(0.3),
                    checkmarkColor: Colors.deepPurpleAccent,
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        Expanded(
          child: filteredCoursesState.when(
            data: (courses) {
              if (courses.isEmpty) {
                return const Center(child: Text("No hay cursos con este estado."));
              }
              return RefreshIndicator(
                onRefresh: () async {
                  await ref.read(courseListProvider.notifier).fetchCourses();
                },
                child: ListView.builder(
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return CourseCard(
                      course: course,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CourseDetailScreen(courseId: course.id),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, stack) => Center(child: Text("Error: ${e.toString()}")),
          ),
        ),
      ],
    );
  }
}
