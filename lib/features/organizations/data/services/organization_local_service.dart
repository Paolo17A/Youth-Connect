import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:ywda/features/organizations/data/models/organization_model.dart';

class OrganizationLocalService {
  static const _assetPath = 'lib/core/seed/organizations.json';

  Future<List<OrganizationModel>> loadOrganizations() async {
    final json = await rootBundle.loadString(_assetPath);
    final list = jsonDecode(json) as List<dynamic>;
    return list
        .map((e) => OrganizationModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
