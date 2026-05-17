// File: lib/models/experience_model.dart

import 'package:equatable/equatable.dart';

class ExperienceModel extends Equatable {
  final String id;
  final String company;
  final String role;
  final String duration;
  final String location;
  final String type;
  final String description;
  final List<String> achievements;
  final String logoUrl;
  final int order;

  const ExperienceModel({
    required this.id,
    required this.company,
    required this.role,
    required this.duration,
    required this.location,
    required this.type,
    required this.description,
    required this.achievements,
    required this.logoUrl,
    required this.order,
  });

  factory ExperienceModel.fromMap(String id, Map<String, dynamic> map) {
    return ExperienceModel(
      id: id,
      company: map['company'] ?? '',
      role: map['role'] ?? '',
      duration: map['duration'] ?? '',
      location: map['location'] ?? '',
      type: map['type'] ?? 'Full-time',
      description: map['description'] ?? '',
      achievements: List<String>.from(map['achievements'] ?? []),
      logoUrl: map['logoUrl'] ?? '',
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'company': company,
      'role': role,
      'duration': duration,
      'location': location,
      'type': type,
      'description': description,
      'achievements': achievements,
      'logoUrl': logoUrl,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [
    id,
    company,
    role,
    duration,
    location,
    type,
    description,
    achievements,
    logoUrl,
    order,
  ];
}
