import 'package:flutter/material.dart';

import '../models/snapi_category.dart';
import '../services/auth_storage.dart';
import 'list_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _auth = AuthStorage();

  String? _username;

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {
    final u = await _auth.getLoggedInUsername();
    if (!mounted) return;
    setState(() => _username = u);
  }

  void _openCategory(SnapiCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SnapiListScreen(category: category),
      ),
    );
  }

  Future<void> _logout() async {
    await _auth.clearLoggedInUser();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final username = _username ?? '...';

    final categories = <SnapiCategory>[
      SnapiCategory.news,
      SnapiCategory.blog,
      SnapiCategory.report,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Hai, $username!'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Card(
            elevation: 2,
            child: ListTile(
              title: Text(category.title),
              subtitle: Text(category.description),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openCategory(category),
            ),
          );
        },
      ),
    );
  }
}
