import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/skill_model.dart';

abstract class SkillsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SkillsInitial extends SkillsState {}

class SkillsLoading extends SkillsState {}

class SkillsLoaded extends SkillsState {
  final List<SkillModel> skills;
  final List<String> categories;

  SkillsLoaded({required this.skills, required this.categories});

  @override
  List<Object?> get props => [skills, categories];
}

class SkillsError extends SkillsState {
  final String message;
  SkillsError({required this.message});
  @override
  List<Object?> get props => [message];
}
