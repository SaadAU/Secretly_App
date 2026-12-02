import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secretly_app/app_providers.dart';
import 'package:secretly_app/core/errors/app_exception.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _biometricEnabled = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadBiometric);
  }

  Future<void> _loadBiometric() async {
    final has = await ref.read(authControllerProvider.notifier).hasBiometric();
    if (mounted) {
      setState(() => _biometricEnabled = has);
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    setState(() => _busy = true);
    if (value) {
      await ref.read(authControllerProvider.notifier).enableBiometric();
    } else {
      await ref.read(authControllerProvider.notifier).disableBiometric();
    }
    if (mounted) {
      setState(() {
        _biometricEnabled = value;
        _busy = false;
      });
    }
  }

  Future<void> _backupExport() async {
    final ctrl = TextEditingController();
    final password = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Backup password'),
        content: TextField(
          controller: ctrl,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Enter backup password'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text),
            child: const Text('Export'),
          ),
        ],
      ),
    );
    if (password == null) {
      return;
    }

    try {
      await ref
          .read(backupServiceProvider)
          .exportVault(backupPassword: password);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Backup exported.')));
      }
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<void> _backupImport() async {
    final ctrl = TextEditingController();
    bool overwrite = false;
    final data = await showDialog<(String, bool)>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Restore backup'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Backup password'),
              ),
              CheckboxListTile(
                value: overwrite,
                onChanged: (v) => setStateDialog(() => overwrite = v ?? false),
                title: const Text('Overwrite current vault data'),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, (ctrl.text, overwrite)),
              child: const Text('Import'),
            ),
          ],
        ),
      ),
    );

    if (data == null) {
      return;
    }

    try {
      await ref
          .read(backupServiceProvider)
          .importVault(backupPassword: data.$1, overwrite: data.$2);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Backup imported.')));
      }
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            title: const Text('Biometric unlock'),
            subtitle: const Text(
              'Use Android keystore-backed biometric convenience unlock.',
            ),
            trailing: Switch(
              value: _biometricEnabled,
              onChanged: _busy ? null : _toggleBiometric,
            ),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Auto lock (minutes)'),
            subtitle: Text('${auth.autoLockMinutes} min'),
          ),
        ),
        Slider(
          min: 1,
          max: 30,
          divisions: 29,
          value: auth.autoLockMinutes.toDouble(),
          onChanged: (value) => ref
              .read(authControllerProvider.notifier)
              .setAutoLockMinutes(value.round()),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _backupExport,
          icon: const Icon(Icons.upload_file),
          label: const Text('Export encrypted backup'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: _backupImport,
          icon: const Icon(Icons.download),
          label: const Text('Import encrypted backup'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => ref.read(authControllerProvider.notifier).lock(),
          icon: const Icon(Icons.lock),
          label: const Text('Lock vault now'),
        ),
      ],
    );
  }
}
