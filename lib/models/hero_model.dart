// File: lib/models/hero_model.dart

import 'package:equatable/equatable.dart';

class HeroModel extends Equatable {
  final String name;
  final List<String> roles;
  final String tagline;
  final String resumeUrl;
  final String avatarUrl;
  final SocialsModel socials;

  const HeroModel({
    required this.name,
    required this.roles,
    required this.tagline,
    required this.resumeUrl,
    required this.avatarUrl,
    required this.socials,
  });

  factory HeroModel.fromMap(Map<String, dynamic> map) {
    return HeroModel(
      name: map['name'] ?? '',
      roles: List<String>.from(map['roles'] ?? []),
      tagline: map['tagline'] ?? '',
      resumeUrl: map['resumeUrl'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      socials: SocialsModel.fromMap(
        Map<String, dynamic>.from(map['socials'] ?? {}),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'roles': roles,
      'tagline': tagline,
      'resumeUrl': resumeUrl,
      'avatarUrl': avatarUrl,
      'socials': socials.toMap(),
    };
  }

  HeroModel copyWith({
    String? name,
    List<String>? roles,
    String? tagline,
    String? resumeUrl,
    String? avatarUrl,
    SocialsModel? socials,
  }) {
    return HeroModel(
      name: name ?? this.name,
      roles: roles ?? this.roles,
      tagline: tagline ?? this.tagline,
      resumeUrl: resumeUrl ?? this.resumeUrl,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      socials: socials ?? this.socials,
    );
  }

  @override
  List<Object?> get props => [
    name,
    roles,
    tagline,
    resumeUrl,
    avatarUrl,
    socials,
  ];
}

class SocialsModel extends Equatable {
  final String github;
  final String linkedin;
  final String twitter;
  final String whatsapp;
  final String instagram;

  const SocialsModel({
    required this.github,
    required this.linkedin,
    required this.twitter,
    required this.whatsapp,
    required this.instagram,
  });

  factory SocialsModel.fromMap(Map<String, dynamic> map) {
    return SocialsModel(
      github: map['github'] ?? '',
      linkedin: map['linkedin'] ?? '',
      twitter: map['twitter'] ?? '',
      whatsapp: map['whatsapp'] ?? '',
      instagram: map['instagram'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'github': github,
      'linkedin': linkedin,
      'twitter': twitter,
      'whatsapp': whatsapp,
      'instagram': instagram,
    };
  }

  @override
  List<Object?> get props => [github, linkedin, twitter, whatsapp, instagram];
}
