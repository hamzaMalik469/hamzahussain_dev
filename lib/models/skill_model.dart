// File: lib/models/skill_model.dart

import 'package:equatable/equatable.dart';

class SkillModel extends Equatable {
  final String id;
  final String name;
  final String category;
  final int percentage;
  final String iconUrl;
  final int order;

  const SkillModel({
    required this.id,
    required this.name,
    required this.category,
    required this.percentage,
    required this.iconUrl,
    required this.order,
  });

  factory SkillModel.fromMap(String id, Map<String, dynamic> map) {
    return SkillModel(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      percentage: map['percentage'] ?? 0,
      iconUrl: map['iconUrl'] ?? '',
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'percentage': percentage,
      'iconUrl': iconUrl,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [id, name, category, percentage, iconUrl, order];
}
