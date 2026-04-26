import 'package:flutter/material.dart';
import '../domain/company_entity.dart';
import '../data/company_repository.dart';

class CompanyController extends ChangeNotifier {
  final CompanyRepository _repository = CompanyRepository();
  List<Company> _companies = [];

  List<Company> get companies => _companies;
  List<Company> get appliedCompanies =>
      _companies.where((c) => c.isApplied).toList();

  Future<void> init() async {
    _companies = await _repository.getCompanies();
    notifyListeners();
  }

  // Logic for updating application status.
  void applyToCompany(String name) {
    final index = _companies.indexWhere((c) => c.name == name);
    if (index != -1) {
      _companies[index].isApplied = true;
      notifyListeners();
    }
  }
}
