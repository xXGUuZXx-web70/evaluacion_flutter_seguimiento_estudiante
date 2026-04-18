import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/course_provider.dart';

class CoursesPage extends ConsumerWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(courseProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Cursos")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              ref.read(courseProvider.notifier).loadCourses();
            },
            child: const Text("Cargar cursos"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              itemBuilder: (_, i) {
                final c = courses[i];

                return Card(
                  child: ListTile(
                    title: Text(c.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.description),
                        TweenAnimationBuilder(
                          tween: Tween(begin: 0.0, end: c.progress),
                          duration: const Duration(seconds: 1),
                          builder: (_, value, __) {
                            return LinearProgressIndicator(
                                value: value as double);
                          },
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        ref
                            .read(courseProvider.notifier)
                            .advance(c.id, (c.progress + 0.1).clamp(0, 1));
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}