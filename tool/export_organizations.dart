import 'dart:convert';
import 'dart:io';

import 'package:ywda/core/models/organization_model.dart';

String slugify(String name) {
  return name
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
}

void main() {
  final list = allOrganizations.map((org) {
    return {
      'id': slugify(org.name),
      'name': org.name,
      'nature': org.nature,
      'contactDetails': org.contactDetails,
      'intro': org.intro,
      'socMed': org.socMed,
      'logoURL': org.logoURL,
      'coverURL': org.coverURL,
    };
  }).toList();

  final file = File('lib/core/seed/organizations.json');
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(list));
  stdout.writeln('Exported ${list.length} organizations to ${file.path}');
}
