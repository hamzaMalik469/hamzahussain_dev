// lib/features/portfolio/widgets/certifications/certifications_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/certifications_repository.dart';
import 'certifications_state.dart';

class CertificationsCubit extends Cubit<CertificationsState> {
  final CertificationsRepository _repository;
  CertificationsCubit({required CertificationsRepository repository})
    : _repository = repository,
      super(CertificationsInitial());

  Future<void> loadCertifications() async {
    emit(CertificationsLoading());
    try {
      final certs = await _repository.getCertifications();
      emit(CertificationsLoaded(certifications: certs));
    } catch (e) {
      emit(CertificationsError(message: e.toString()));
    }
  }
}
