import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/hero_repository.dart';
import 'hero_state.dart';

class HeroCubit extends Cubit<HeroState> {
  final HeroRepository _repository;

  HeroCubit({required HeroRepository repository})
    : _repository = repository,
      super(HeroInitial());

  Future<void> loadHero() async {
    emit(HeroLoading());
    try {
      final hero = await _repository.getHero();
      if (hero != null) {
        emit(HeroLoaded(hero: hero));
      } else {
        emit(HeroError(message: 'Hero data not found'));
      }
    } catch (e) {
      emit(HeroError(message: e.toString()));
    }
  }
}
