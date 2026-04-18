import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final String id;
  final String name;
  final String description;
  final String status;
  final double progressPercentage;

  const Course({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.progressPercentage,
  });

  Course copyWith({
    String? id,
    String? name,
    String? description,
    String? status,
    double? progressPercentage,
  }) {
    return Course(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      progressPercentage: progressPercentage ?? this.progressPercentage,
    );
  }

  @override
  List<Object?> get props => [id, name, description, status, progressPercentage];
}
