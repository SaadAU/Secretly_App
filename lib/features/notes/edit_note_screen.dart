import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secretly_app/app_providers.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/data/repositories/models.dart';

class EditNoteScreen extends ConsumerStatefulWidget {
  const EditNoteScreen({super.key, this.existing});

  final dynamic existing;

  @override
  ConsumerState<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends ConsumerState<EditNoteScreen> {
  late final TextEditingController _title;
  late final TextEditingController _content;
  bool _saving = false;

  SecureNoteView? get _existing => widget.existing is SecureNoteView
      ? widget.existing as SecureNoteView
      : null;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: _existing?.title ?? '');
    _content = TextEditingController(text: _existing?.content ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref
          .read(vaultRepositoryProvider)
          .saveSecureNote(
            SecureNoteInput(title: _title.text, content: _content.text),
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
        title: Text(_existing == null ? 'New secure note' : 'Edit secure note'),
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
            controller: _content,
            maxLines: 14,
            decoration: const InputDecoration(labelText: 'Encrypted content*'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const CircularProgressIndicator()
                : const Text('Save note'),
          ),
        ],
      ),
    );
  }
}
