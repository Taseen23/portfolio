import 'package:url_launcher/url_launcher.dart';

/// Opens external links and the mail client on every platform.
abstract final class UrlHelper {
  static Future<bool> open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<bool> sendEmail({
    required String to,
    String subject = '',
    String body = '',
  }) {
    final query = {
      'subject': subject,
      'body': body,
    }.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');

    return launchUrl(Uri.parse('mailto:$to?$query'));
  }
}
