// lib/features/portfolio/widgets/contact/contact_state.dart
import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/contact_model.dart';

abstract class ContactState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactLoaded extends ContactState {
  final ContactModel contact;
  ContactLoaded({required this.contact});
  @override
  List<Object?> get props => [contact];
}

class ContactError extends ContactState {
  final String message;
  ContactError({required this.message});
  @override
  List<Object?> get props => [message];
}

class ContactFormSubmitting extends ContactState {}

class ContactFormSuccess extends ContactState {}

class ContactFormError extends ContactState {
  final String message;
  ContactFormError({required this.message});
  @override
  List<Object?> get props => [message];
}
