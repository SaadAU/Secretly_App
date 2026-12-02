import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secretly_app/features/credentials/credential_list_screen.dart';
import 'package:secretly_app/features/notes/notes_list_screen.dart';
import 'package:secretly_app/features/settings/settings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const CredentialListScreen(),
      const NotesListScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Secretly Vault'),
        actions: [
          IconButton(
            onPressed: () => context.push('/credential/edit'),
            icon: const Icon(Icons.add),
            tooltip: 'Add credential',
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.key), label: 'Credentials'),
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined),
            label: 'Notes',
          ),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
