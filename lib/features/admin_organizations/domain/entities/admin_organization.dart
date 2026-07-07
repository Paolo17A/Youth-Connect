// TODO: Admin-managed organizations (Firestore orgs) — implement next session.

class AdminOrganization {
  const AdminOrganization({
    required this.docId,
    required this.name,
    required this.nature,
    required this.contactDetails,
    required this.intro,
    required this.socMed,
    this.logoURL = '',
    this.coverURL = '',
    this.members = const [],
  });

  final String docId;
  final String name;
  final String nature;
  final String contactDetails;
  final String intro;
  final String socMed;
  final String logoURL;
  final String coverURL;
  final List<String> members;
}
