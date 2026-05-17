// File: lib/models/about_model.dart

import 'package:equatable/equatable.dart';

class AboutModel extends Equatable {
  final String summary;
  final String objective;
  final String avatarUrl;
  final StatsModel stats;
  final List<EducationModel> education;

  const AboutModel({
    required this.summary,
    required this.objective,
    required this.avatarUrl,
    required this.stats,
    required this.education,
  });

  factory AboutModel.fromMap(Map<String, dynamic> map) {
    return AboutModel(
      summary: map['summary'] ?? '',
      objective: map['objective'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      stats: StatsModel.fromMap(Map<String, dynamic>.from(map['stats'] ?? {})),
      education: (map['education'] as List<dynamic>? ?? [])
          .map((e) => EducationModel.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'summary': summary,
      'objective': objective,
      'avatarUrl': avatarUrl,
      'stats': stats.toMap(),
      'education': education.map((e) => e.toMap()).toList(),
    };
  }

  @override
  List<Object?> get props => [summary, objective, avatarUrl, stats, education];
}

class StatsModel extends Equatable {
  final int projectsCompleted;
  final int yearsExperience;
  final int happyClients;
  final int certificationsCount;

  const StatsModel({
    required this.projectsCompleted,
    required this.yearsExperience,
    required this.happyClients,
    required this.certificationsCount,
  });

  factory StatsModel.fromMap(Map<String, dynamic> map) {
    return StatsModel(
      projectsCompleted: map['projectsCompleted'] ?? 0,
      yearsExperience: map['yearsExperience'] ?? 0,
      happyClients: map['happyClients'] ?? 0,
      certificationsCount: map['certificationsCount'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'projectsCompleted': projectsCompleted,
      'yearsExperience': yearsExperience,
      'happyClients': happyClients,
      'certificationsCount': certificationsCount,
    };
  }

  @override
  List<Object?> get props => [
    projectsCompleted,
    yearsExperience,
    happyClients,
    certificationsCount,
  ];
}

class EducationModel extends Equatable {
  final String degree;
  final String institution;
  final String year;
  final String grade;
  final String description;

  const EducationModel({
    required this.degree,
    required this.institution,
    required this.year,
    required this.grade,
    required this.description,
  });

  factory EducationModel.fromMap(Map<String, dynamic> map) {
    return EducationModel(
      degree: map['degree'] ?? '',
      institution: map['institution'] ?? '',
      year: map['year'] ?? '',
      grade: map['grade'] ?? '',
      description: map['description'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'degree': degree,
      'institution': institution,
      'year': year,
      'grade': grade,
      'description': description,
    };
  }

  @override
  List<Object?> get props => [degree, institution, year, grade, description];
}
