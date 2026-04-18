import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final int id;
  final String title;
  final String description;
  final double progress;

  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.progress,
  });

  @override
  List<Object?> get props => [id, title, description, progress];
}