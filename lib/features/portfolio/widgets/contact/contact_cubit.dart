// lib/features/portfolio/widgets/contact/contact_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/repositories/contact_repository.dart';
import 'package:hamza_hussain_dev/services/contact_service.dart';
import 'contact_state.dart';

class ContactCubit extends Cubit<ContactState> {
  final ContactRepository _repository;
  final ContactService _contactService;

  ContactCubit({
    required ContactRepository repository,
    required ContactService contactService,
  }) : _repository = repository,
       _contactService = contactService,
       super(ContactInitial());

  Future<void> loadContact() async {
    emit(ContactLoading());
    try {
      final contact = await _repository.getContact();
      if (contact != null) {
        emit(ContactLoaded(contact: contact));
      } else {
        emit(ContactError(message: 'Contact data not found'));
      }
    } catch (e) {
      emit(ContactError(message: e.toString()));
    }
  }

  Future<void> sendEmail(String email, {String? subject, String? body}) async {
    await _contactService.sendEmail(email: email, subject: subject, body: body);
  }

  Future<void> openWhatsApp(String phone, {String? message}) async {
    await _contactService.openWhatsApp(phone: phone, message: message);
  }

  Future<void> openUrl(String url) async {
    await _contactService.openUrl(url);
  }
}
