import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/hero_model.dart';

abstract class HeroState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HeroInitial extends HeroState {}

class HeroLoading extends HeroState {}

class HeroLoaded extends HeroState {
  final HeroModel hero;
   HeroLoaded({required this.hero});
  @override
  List<Object?> get props => [hero];
}

class HeroError extends HeroState {
  final String message;
   HeroError({required this.message});
  @override
  List<Object?> get props => [message];
}
