class Company {
  final String name;
  final String logoPath;
  final String linkedInUrl;
  final String category;
  bool isApplied;

  Company({
    required this.name,
    required this.logoPath,
    required this.linkedInUrl,
    required this.category,
    this.isApplied = false,
  });
}
