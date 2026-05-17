// lib/features/portfolio/widgets/testimonials/testimonials_state.dart
import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/testimonial_model.dart';

abstract class TestimonialsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TestimonialsInitial extends TestimonialsState {}

class TestimonialsLoading extends TestimonialsState {}

class TestimonialsLoaded extends TestimonialsState {
  final List<TestimonialModel> testimonials;
  TestimonialsLoaded({required this.testimonials});
  @override
  List<Object?> get props => [testimonials];
}

class TestimonialsError extends TestimonialsState {
  final String message;
  TestimonialsError({required this.message});
  @override
  List<Object?> get props => [message];
}
