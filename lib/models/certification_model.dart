// File: lib/models/certification_model.dart

import 'package:equatable/equatable.dart';

class CertificationModel extends Equatable {
  final String id;
  final String title;
  final String issuer;
  final String date;
  final String imageUrl;
  final String verifyUrl;
  final int order;

  const CertificationModel({
    required this.id,
    required this.title,
    required this.issuer,
    required this.date,
    required this.imageUrl,
    required this.verifyUrl,
    required this.order,
  });

  factory CertificationModel.fromMap(String id, Map<String, dynamic> map) {
    return CertificationModel(
      id: id,
      title: map['title'] ?? '',
      issuer: map['issuer'] ?? '',
      date: map['date'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      verifyUrl: map['verifyUrl'] ?? '',
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'issuer': issuer,
      'date': date,
      'imageUrl': imageUrl,
      'verifyUrl': verifyUrl,
      'order': order,
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    issuer,
    date,
    imageUrl,
    verifyUrl,
    order,
  ];
}
