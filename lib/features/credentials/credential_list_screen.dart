import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secretly_app/app_providers.dart';
import 'package:secretly_app/core/security/clipboard_service.dart';
import 'package:secretly_app/data/repositories/models.dart';

class CredentialListScreen extends ConsumerStatefulWidget {
  const CredentialListScreen({super.key});

  @override
  ConsumerState<CredentialListScreen> createState() =>
      _CredentialListScreenState();
}

class _CredentialListScreenState extends ConsumerState<CredentialListScreen> {
  final _queryController = TextEditingController();
  final _clipboard = ClipboardService();
  bool _favoritesOnly = false;

  @override
  void dispose() {
    _queryController.dispose();
    _clipboard.dispose();
    super.dispose();
  }

  Future<List<CredentialView>> _load() {
    return ref
        .read(vaultRepositoryProvider)
        .getCredentials(
          query: _queryController.text,
          favoritesOnly: _favoritesOnly,
        );
  }

  Future<void> _delete(int id) async {
    await ref.read(vaultRepositoryProvider).deleteCredential(id);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _queryController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search title, username, app name',
                  ),
                  onSubmitted: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('Favorites'),
                selected: _favoritesOnly,
                onSelected: (value) => setState(() => _favoritesOnly = value),
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<CredentialView>>(
            future: _load(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              final rows = snapshot.data ?? const [];
              if (rows.isEmpty) {
                return const Center(
                  child: Text('No credentials yet. Add your first account.'),
                );
              }

              return ListView.separated(
                itemCount: rows.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final row = rows[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(row.title.characters.first.toUpperCase()),
                    ),
                    title: Text(row.title),
                    subtitle: Text(
                      '${row.username}${row.accountLabel == null ? '' : ' • ${row.accountLabel}'}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'edit') {
                          if (!context.mounted) {
                            return;
                          }
                          context.push('/credential/edit', extra: row);
                        } else if (value == 'copy_username') {
                          await _clipboard.copySecret(row.username);
                        } else if (value == 'copy_password') {
                          await _clipboard.copySecret(row.password);
                        } else if (value == 'delete') {
                          await _delete(row.id);
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(
                          value: 'copy_username',
                          child: Text('Copy username'),
                        ),
                        PopupMenuItem(
                          value: 'copy_password',
                          child: Text('Copy password'),
                        ),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                    onTap: () => context.push('/credential/edit', extra: row),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
