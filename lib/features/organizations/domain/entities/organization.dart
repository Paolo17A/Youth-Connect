class Organization {
  const Organization({
    required this.id,
    required this.name,
    required this.nature,
    required this.contactDetails,
    required this.intro,
    required this.socMed,
    this.logoURL = '',
    this.coverURL = '',
  });

  final String id;
  final String name;
  final String nature;
  final String contactDetails;
  final String intro;
  final String socMed;
  final String logoURL;
  final String coverURL;
}
