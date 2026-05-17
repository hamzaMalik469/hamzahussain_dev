// File: lib/models/service_model.dart

import 'package:equatable/equatable.dart';

class ServiceModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String color;
  final int order;

  const ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.order,
  });

  factory ServiceModel.fromMap(String id, Map<String, dynamic> map) {
    return ServiceModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      icon: map['icon'] ?? '',
      color: map['color'] ?? '#6C63FF',
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'icon': icon,
      'color': color,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [id, title, description, icon, color, order];
}
