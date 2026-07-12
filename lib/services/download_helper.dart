import 'download_helper_stub.dart'
    if (dart.library.html) 'download_helper_web.dart';

Future<void> triggerDownload(String url) async {
  if (url.trim().isEmpty) {
    throw ArgumentError('URL cannot be empty');
  }

  final uri = Uri.parse(url);
  await triggerDownloadImpl(uri);
}
