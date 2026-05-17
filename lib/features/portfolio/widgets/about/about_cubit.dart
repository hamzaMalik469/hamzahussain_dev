import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/about_repository.dart';
import 'about_state.dart';

class AboutCubit extends Cubit<AboutState> {
  final AboutRepository _repository;

  AboutCubit({required AboutRepository repository})
    : _repository = repository,
      super(AboutInitial());

  Future<void> loadAbout() async {
    emit(AboutLoading());
    try {
      final about = await _repository.getAbout();
      if (about != null) {
        emit(AboutLoaded(about: about));
      } else {
        emit(AboutError(message: 'About data not found'));
      }
    } catch (e) {
      emit(AboutError(message: e.toString()));
    }
  }
}
