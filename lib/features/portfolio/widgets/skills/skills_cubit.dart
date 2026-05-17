import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/skills_repository.dart';
import 'skills_state.dart';

class SkillsCubit extends Cubit<SkillsState> {
  final SkillsRepository _repository;

  SkillsCubit({required SkillsRepository repository})
    : _repository = repository,
      super(SkillsInitial());

  Future<void> loadSkills() async {
    emit(SkillsLoading());
    try {
      final skills = await _repository.getSkills();
      final categories = skills.map((s) => s.category).toSet().toList();
      emit(SkillsLoaded(skills: skills, categories: categories));
    } catch (e) {
      emit(SkillsError(message: e.toString()));
    }
  }
}
