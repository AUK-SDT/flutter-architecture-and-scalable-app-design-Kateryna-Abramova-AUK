import 'package:flutter/material.dart';
import 'features/companies/presentation/company_controller.dart';
import 'features/companies/presentation/applications_screen.dart';
import 'features/companies/presentation/user_card.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CompanyController _controller = CompanyController();
  int _viewCount = 0;

  @override
  void initState() {
    super.initState();
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Career Portal"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ApplicationsScreen(controller: _controller),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          UserCard(
            userName: "Kateryna Abramova",
            viewCount: _viewCount,
            onExpand: () => setState(() => _viewCount++),
          ),
          const SizedBox(height: 20),
          ListenableBuilder(
            listenable: _controller,
            builder: (context, child) {
              return Column(
                children: _controller.companies
                    .map(
                      (company) => ListTile(
                        title: Text(company.name),
                        subtitle: Text(company.category),
                        trailing: ElevatedButton(
                          onPressed: company.isApplied
                              ? null
                              : () => _controller.applyToCompany(company.name),
                          child: Text(company.isApplied ? "Applied" : "Apply"),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
