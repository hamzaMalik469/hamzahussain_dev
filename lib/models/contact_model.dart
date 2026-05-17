// File: lib/models/contact_model.dart

import 'package:equatable/equatable.dart';

class ContactModel extends Equatable {
  final String email;
  final String phone;
  final String whatsapp;
  final String location;
  final Map<String, String> socials;

  const ContactModel({
    required this.email,
    required this.phone,
    required this.whatsapp,
    required this.location,
    required this.socials,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      whatsapp: map['whatsapp'] ?? '',
      location: map['location'] ?? '',
      socials: Map<String, String>.from(map['socials'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'phone': phone,
      'whatsapp': whatsapp,
      'location': location,
      'socials': socials,
    };
  }

  @override
  List<Object?> get props => [email, phone, whatsapp, location, socials];
}
