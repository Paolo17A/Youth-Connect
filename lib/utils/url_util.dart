import 'dart:developer' as developer;

import 'package:url_launcher/url_launcher.dart';

launchThisURL(String urlString) async {
  final url = Uri.parse(urlString);
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    // Handle the case where the URL cannot be launched
    developer.log('Could not launch $url');
  }
}
