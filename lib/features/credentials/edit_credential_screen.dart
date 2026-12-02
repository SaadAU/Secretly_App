import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secretly_app/app_providers.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/data/repositories/models.dart';

class EditCredentialScreen extends ConsumerStatefulWidget {
  const EditCredentialScreen({super.key, this.existing});

  final dynamic existing;

  @override
  ConsumerState<EditCredentialScreen> createState() =>
      _EditCredentialScreenState();
}

class _EditCredentialScreenState extends ConsumerState<EditCredentialScreen> {
  late final TextEditingController _title;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late final TextEditingController _website;
  late final TextEditingController _notes;
  late final TextEditingController _appName;
  late final TextEditingController _packageName;
  late final TextEditingController _accountLabel;
  bool _favorite = false;
  bool _showPassword = false;
  bool _saving = false;

  CredentialView? get _existing => widget.existing is CredentialView
      ? widget.existing as CredentialView
      : null;

  @override
  void initState() {
    super.initState();
    final e = _existing;
    _title = TextEditingController(text: e?.title ?? '');
    _username = TextEditingController(text: e?.username ?? '');
    _password = TextEditingController(text: e?.password ?? '');
    _website = TextEditingController(text: e?.websiteUrl ?? '');
    _notes = TextEditingController(text: e?.notes ?? '');
    _appName = TextEditingController(text: e?.applicationName ?? '');
    _packageName = TextEditingController(text: e?.packageName ?? '');
    _accountLabel = TextEditingController(text: e?.accountLabel ?? '');
    _favorite = e?.favorite ?? false;
  }

  @override
  void dispose() {
    _title.dispose();
    _username.dispose();
    _password.dispose();
    _website.dispose();
    _notes.dispose();
    _appName.dispose();
    _packageName.dispose();
    _accountLabel.dispose();
    super.dispose();
  }

  String _generatePassword() {
    const chars =
        'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#%^&*()-_=+';
    final random = Random.secure();
    return List.generate(20, (_) => chars[random.nextInt(chars.length)]).join();
  }

  Future<void> _save() async {
    setState(() => _saving = true);

    try {
      await ref
          .read(vaultRepositoryProvider)
          .saveCredential(
            CredentialInput(
              title: _title.text,
              username: _username.text,
              password: _password.text,
              websiteUrl: _website.text.trim().isEmpty
                  ? null
                  : _website.text.trim(),
              notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
              favorite: _favorite,
              applicationName: _appName.text.trim().isEmpty
                  ? null
                  : _appName.text.trim(),
              packageName: _packageName.text.trim().isEmpty
                  ? null
                  : _packageName.text.trim(),
              accountLabel: _accountLabel.text.trim().isEmpty
                  ? null
                  : _accountLabel.text.trim(),
            ),
            existingId: _existing?.id,
          );
      if (mounted) {
        context.pop();
      }
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'New credential' : 'Edit credential'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Title*'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _accountLabel,
            decoration: const InputDecoration(
              labelText: 'Account label (Personal/Work)',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _username,
            decoration: const InputDecoration(labelText: 'Username or email*'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _password,
            obscureText: !_showPassword,
            decoration: InputDecoration(
              labelText: 'Password*',
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      _showPassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _showPassword = !_showPassword),
                  ),
                  IconButton(
                    icon: const Icon(Icons.password),
                    onPressed: () =>
                        setState(() => _password.text = _generatePassword()),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _website,
            decoration: const InputDecoration(labelText: 'Website URL'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _appName,
            decoration: const InputDecoration(
              labelText: 'Application or service name',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _packageName,
            decoration: const InputDecoration(
              labelText: 'Android package name',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Secure notes'),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: _favorite,
            onChanged: (value) => setState(() => _favorite = value),
            contentPadding: EdgeInsets.zero,
            title: const Text('Favorite'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const CircularProgressIndicator()
                : const Text('Save credential'),
          ),
        ],
      ),
    );
  }
}
