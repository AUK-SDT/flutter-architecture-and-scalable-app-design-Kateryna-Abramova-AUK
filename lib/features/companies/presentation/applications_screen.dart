import 'package:flutter/material.dart';
import 'company_controller.dart';

// New screen to track applied companies.
class ApplicationsScreen extends StatelessWidget {
  final CompanyController controller;

  const ApplicationsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final applied = controller.appliedCompanies;

    return Scaffold(
      appBar: AppBar(title: const Text("My Applications")),
      body: applied.isEmpty
          ? const Center(child: Text("No applications yet."))
          : ListView.builder(
              itemCount: applied.length,
              itemBuilder: (context, index) {
                final company = applied[index];
                return ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text(company.name),
                  subtitle: Text(company.category),
                );
              },
            ),
    );
  }
}
