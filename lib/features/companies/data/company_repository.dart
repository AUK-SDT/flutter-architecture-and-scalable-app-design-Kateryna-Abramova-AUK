import '../domain/company_entity.dart';

class CompanyRepository {
  Future<List<Company>> getCompanies() async {
    // Simulating data from an external API
    return [
      Company(
        name: 'Blackstone',
        logoPath: 'assets/images/blackstone_logo.png',
        linkedInUrl: 'https://linkedin.com/company/blackstonegroup/',
        category: 'Finance & Investment',
      ),
      Company(
        name: 'Citadel',
        logoPath: 'assets/images/citadel_logo.png',
        linkedInUrl: 'https://linkedin.com/company/citadel-llc/',
        category: 'Finance & Investment',
      ),
      Company(
        name: 'McKinsey',
        logoPath: 'assets/images/mckinsey_logo.png',
        linkedInUrl: 'https://linkedin.com/company/mckinsey-&-company/',
        category: 'Strategy Consulting',
      ),
    ];
  }
}
