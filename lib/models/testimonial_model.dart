// File: lib/models/testimonial_model.dart

import 'package:equatable/equatable.dart';

class TestimonialModel extends Equatable {
  final String id;
  final String name;
  final String role;
  final String company;
  final String message;
  final String avatarUrl;
  final double rating;
  final int order;

  const TestimonialModel({
    required this.id,
    required this.name,
    required this.role,
    required this.company,
    required this.message,
    required this.avatarUrl,
    required this.rating,
    required this.order,
  });

  factory TestimonialModel.fromMap(String id, Map<String, dynamic> map) {
    return TestimonialModel(
      id: id,
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      company: map['company'] ?? '',
      message: map['message'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      rating: (map['rating'] ?? 5.0).toDouble(),
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'role': role,
      'company': company,
      'message': message,
      'avatarUrl': avatarUrl,
      'rating': rating,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    role,
    company,
    message,
    avatarUrl,
    rating,
    order,
  ];
}
