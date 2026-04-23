import 'package:url_launcher/url_launcher.dart';

Future<void> openPlatform(String type) async {
  final urls = {
    "google_form": "https://forms.google.com",
    "kahoot": "https://kahoot.com",
    "quizizz": "https://quizizz.com",
    "mentimeter": "https://mentimeter.com",
  };

  await launchUrl(Uri.parse(urls[type]!),
      mode: LaunchMode.externalApplication);
}