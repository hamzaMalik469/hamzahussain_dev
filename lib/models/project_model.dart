// File: lib/models/project_model.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class ProjectModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String longDescription;
  final String thumbnailUrl;
  final List<String> images;
  final List<String> techStack;
  final String category;
  final String githubUrl;
  final String liveUrl;
  final bool featured;
  final int order;
  final DateTime? createdAt;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.longDescription,
    required this.thumbnailUrl,
    required this.images,
    required this.techStack,
    required this.category,
    required this.githubUrl,
    required this.liveUrl,
    required this.featured,
    required this.order,
    this.createdAt,
  });

  factory ProjectModel.fromMap(String id, Map<String, dynamic> map) {
    return ProjectModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      longDescription: map['longDescription'] ?? '',
      thumbnailUrl: map['thumbnailUrl'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      techStack: List<String>.from(map['techStack'] ?? []),
      category: map['category'] ?? 'Other',
      githubUrl: map['githubUrl'] ?? '',
      liveUrl: map['liveUrl'] ?? '',
      featured: map['featured'] ?? false,
      order: map['order'] ?? 0,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'longDescription': longDescription,
      'thumbnailUrl': thumbnailUrl,
      'images': images,
      'techStack': techStack,
      'category': category,
      'githubUrl': githubUrl,
      'liveUrl': liveUrl,
      'featured': featured,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    longDescription,
    thumbnailUrl,
    images,
    techStack,
    category,
    githubUrl,
    liveUrl,
    featured,
    order,
    createdAt,
  ];
}
