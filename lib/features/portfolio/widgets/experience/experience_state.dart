// lib/features/portfolio/widgets/experience/experience_state.dart
import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/experience_model.dart';

abstract class ExperienceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ExperienceInitial extends ExperienceState {}

class ExperienceLoading extends ExperienceState {}

class ExperienceLoaded extends ExperienceState {
  final List<ExperienceModel> experiences;
   ExperienceLoaded({required this.experiences});
  @override
  List<Object?> get props => [experiences];
}

class ExperienceError extends ExperienceState {
  final String message;
   ExperienceError({required this.message});
  @override
  List<Object?> get props => [message];
}
