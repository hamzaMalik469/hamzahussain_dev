// lib/features/portfolio/widgets/services/services_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/services_repository.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final ServicesRepository _repository;
  ServicesCubit({required ServicesRepository repository})
    : _repository = repository,
      super(ServicesInitial());

  Future<void> loadServices() async {
    emit(ServicesLoading());
    try {
      final services = await _repository.getServices();
      emit(ServicesLoaded(services: services));
    } catch (e) {
      emit(ServicesError(message: e.toString()));
    }
  }
}
