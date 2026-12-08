// screens/entry_editor_screen.dart
import 'package:flutter/material.dart';
import '../models/translation_entry.dart';
import '../services/entry_validator_service.dart';
import '../widgets/validation_banner.dart';

class EntryEditorScreen extends StatefulWidget {
  final String? initialKey;
  final TranslationEntry? initialEntry;

  const EntryEditorScreen({super.key, this.initialKey, this.initialEntry});

  @override
  State<EntryEditorScreen> createState() => _EntryEditorScreenState();
}

class _EntryEditorScreenState extends State<EntryEditorScreen> {
  final EntryValidatorService _validatorService = EntryValidatorService();
  late final TextEditingController _keyController;
  late final TextEditingController _valueController;
  late final TextEditingController _descController;
  late final TextEditingController _paramsController;
  late final TextEditingController _maxLengthController;
  late EntryStatus _status;

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController(text: widget.initialKey ?? '');
    _valueController = TextEditingController(
      text: widget.initialEntry?.value ?? '',
    );
    _descController = TextEditingController(
      text: widget.initialEntry?.description ?? '',
    );
    _paramsController = TextEditingController(
      text: widget.initialEntry?.params.join(', ') ?? '',
    );
    _maxLengthController = TextEditingController(
      text: widget.initialEntry?.maxLength?.toString() ?? '',
    );
    _status = widget.initialEntry?.status ?? EntryStatus.draft;
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    _descController.dispose();
    _paramsController.dispose();
    _maxLengthController.dispose();
    super.dispose();
  }

  TranslationEntry _buildEntry() {
    final params = _paramsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final maxLength = int.tryParse(_maxLengthController.text.trim());

    return TranslationEntry(
      value: _valueController.text,
      description: _descController.text.trim().isEmpty
          ? null
          : _descController.text.trim(),
      params: params,
      status: _status,
      maxLength: maxLength,
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyText = _keyController.text.trim();
    final builtEntry = _buildEntry();
    final issues = _validatorService.validateKeyAndEntry(keyText, builtEntry);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialKey == null ? 'کلید جدید' : 'ویرایش کلید'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context, MapEntry(keyText, builtEntry));
            },
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _keyController,
            decoration: const InputDecoration(
              labelText: 'کلید (مثال: auth.login.submit_btn)',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _valueController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'متن ترجمه (جای‌نگهدار به شکل {name})',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _paramsController,
            decoration: const InputDecoration(
              labelText: 'پارامترها با کاما (مثال: name, count)',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'توضیح زمینه / راهنمای مترجم',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _maxLengthController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'حداکثر طول مجاز (اختیاری)',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<EntryStatus>(
            value: _status,
            decoration: const InputDecoration(
              labelText: 'وضعیت',
              border: OutlineInputBorder(),
            ),
            items: EntryStatus.values
                .map((s) => DropdownMenuItem(value: s, child: Text(s.labelFa)))
                .toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() => _status = val);
              }
            },
          ),
          ValidationBanner(issues: issues),
        ],
      ),
    );
  }
}
