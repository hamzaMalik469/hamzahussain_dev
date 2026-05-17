// lib/features/portfolio/widgets/experience/experience_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/experience_repository.dart';
import 'experience_state.dart';

class ExperienceCubit extends Cubit<ExperienceState> {
  final ExperienceRepository _repository;
  ExperienceCubit({required ExperienceRepository repository})
    : _repository = repository,
      super(ExperienceInitial());

  Future<void> loadExperience() async {
    emit(ExperienceLoading());
    try {
      final experiences = await _repository.getExperience();
      emit(ExperienceLoaded(experiences: experiences));
    } catch (e) {
      emit(ExperienceError(message: e.toString()));
    }
  }
}
