import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secretly_app/app_providers.dart';

class UnlockScreen extends ConsumerStatefulWidget {
  const UnlockScreen({super.key});

  @override
  ConsumerState<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends ConsumerState<UnlockScreen> {
  final _passwordController = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_checkBiometric);
  }

  Future<void> _checkBiometric() async {
    final hasBio = await ref
        .read(authControllerProvider.notifier)
        .hasBiometric();
    if (!mounted || !hasBio) {
      return;
    }
    await _unlockBiometric();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _unlockPassword() async {
    setState(() => _busy = true);
    await ref
        .read(authControllerProvider.notifier)
        .unlockWithPassword(_passwordController.text);
    if (mounted) {
      setState(() => _busy = false);
      final error = ref.read(authControllerProvider).error;
      if (error != null) {
        _show(error);
      }
    }
  }

  Future<void> _unlockBiometric() async {
    setState(() => _busy = true);
    await ref.read(authControllerProvider.notifier).unlockWithBiometric();
    if (mounted) {
      setState(() => _busy = false);
      final error = ref.read(authControllerProvider).error;
      if (error != null) {
        _show(error);
      }
    }
  }

  void _show(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Unlock vault',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter your master password to access credentials and notes.',
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Master password',
                    ),
                    onSubmitted: (_) => _unlockPassword(),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      FilledButton(
                        onPressed: _busy ? null : _unlockPassword,
                        child: const Text('Unlock'),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: _busy ? null : _unlockBiometric,
                        icon: const Icon(Icons.fingerprint),
                        label: const Text('Biometric'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
