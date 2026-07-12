// ignore: deprecated_member_use, avoid_web_libraries_in_flutter
import 'dart:html' as html;

Future<void> triggerDownloadImpl(Uri uri) async {
  final downloadUri = _normalizeDownloadUri(uri);
  final anchor = html.AnchorElement(href: downloadUri.toString())
    ..target = '_blank'
    ..rel = 'noopener'
    ..download = downloadUri.pathSegments.isNotEmpty
        ? downloadUri.pathSegments.last
        : 'download';
  anchor.click();
}

Uri _normalizeDownloadUri(Uri uri) {
  if (uri.host.toLowerCase() != 'github.com') {
    return uri;
  }

  final segments = uri.pathSegments;
  if (segments.length >= 5 && segments[2].toLowerCase() == 'blob') {
    final owner = segments[0];
    final repo = segments[1];
    final branch = segments[3];
    final filePath = segments.sublist(4).join('/');

    if (owner.isNotEmpty &&
        repo.isNotEmpty &&
        branch.isNotEmpty &&
        filePath.isNotEmpty) {
      return Uri.parse(
        'https://raw.githubusercontent.com/$owner/$repo/$branch/$filePath',
      );
    }
  }

  return uri;
}
