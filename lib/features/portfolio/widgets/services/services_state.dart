// lib/features/portfolio/widgets/services/services_state.dart
import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/service_model.dart';

abstract class ServicesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<ServiceModel> services;
  ServicesLoaded({required this.services});
  @override
  List<Object?> get props => [services];
}

class ServicesError extends ServicesState {
  final String message;
  ServicesError({required this.message});
  @override
  List<Object?> get props => [message];
}
