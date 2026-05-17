// lib/features/portfolio/widgets/testimonials/testimonials_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/testimonials_repository.dart';
import 'testimonials_state.dart';

class TestimonialsCubit extends Cubit<TestimonialsState> {
  final TestimonialsRepository _repository;
  TestimonialsCubit({required TestimonialsRepository repository})
    : _repository = repository,
      super(TestimonialsInitial());

  Future<void> loadTestimonials() async {
    emit(TestimonialsLoading());
    try {
      final testimonials = await _repository.getTestimonials();
      emit(TestimonialsLoaded(testimonials: testimonials));
    } catch (e) {
      emit(TestimonialsError(message: e.toString()));
    }
  }
}
