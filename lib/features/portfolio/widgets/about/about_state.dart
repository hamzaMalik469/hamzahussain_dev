import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/about_model.dart';

abstract class AboutState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AboutInitial extends AboutState {}

class AboutLoading extends AboutState {}

class AboutLoaded extends AboutState {
  final AboutModel about;
  AboutLoaded({required this.about});
  @override
  List<Object?> get props => [about];
}

class AboutError extends AboutState {
  final String message;
  AboutError({required this.message});
  @override
  List<Object?> get props => [message];
}
