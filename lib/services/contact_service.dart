// File: lib/services/contact_service.dart

import 'package:url_launcher/url_launcher.dart';

import 'download_helper.dart';

class ContactService {
  /// Launch email client
  Future<void> sendEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        if (subject != null) 'subject': subject,
        if (body != null) 'body': body,
      },
    );
    await _launch(uri);
  }

  /// Open WhatsApp
  Future<void> openWhatsApp({required String phone, String? message}) async {
    final uri = Uri.parse(
      'https://wa.me/$phone${message != null ? '?text=${Uri.encodeComponent(message)}' : ''}',
    );
    await _launch(uri);
  }

  /// Open URL
  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    await _launch(uri);
  }

  /// Launch LinkedIn
  Future<void> openLinkedIn(String profileUrl) async {
    await openUrl(profileUrl);
  }

  /// Launch GitHub
  Future<void> openGitHub(String profileUrl) async {
    await openUrl(profileUrl);
  }

  Future<void> downloadFile(String url) async {
    try {
      await triggerDownload(url);
    } catch (e) {
      throw Exception('Could not download $url: $e');
    }
  }

  Future<void> _launch(Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $uri');
    }
  }
}
