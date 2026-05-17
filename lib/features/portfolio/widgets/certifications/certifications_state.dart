// lib/features/portfolio/widgets/certifications/certifications_state.dart
import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/certification_model.dart';

abstract class CertificationsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CertificationsInitial extends CertificationsState {}

class CertificationsLoading extends CertificationsState {}

class CertificationsLoaded extends CertificationsState {
  final List<CertificationModel> certifications;
  CertificationsLoaded({required this.certifications});
  @override
  List<Object?> get props => [certifications];
}

class CertificationsError extends CertificationsState {
  final String message;
  CertificationsError({required this.message});
  @override
  List<Object?> get props => [message];
}
