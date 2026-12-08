// screens/workspace_screen.dart
import 'package:flutter/material.dart';
import '../models/access_token.dart';
import '../models/locale_document.dart';
import '../models/locale_meta.dart';
import '../models/translation_entry.dart';
import '../services/entry_validator_service.dart';
import '../services/locale_loader_service.dart';
import 'entries_screen.dart';
import 'tokens_screen.dart';

class WorkspaceScreen extends StatefulWidget {
  final TextDirection textDirection;
  final VoidCallback onToggleDirection;

  const WorkspaceScreen({
    super.key,
    required this.textDirection,
    required this.onToggleDirection,
  });

  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen> {
  final LocaleLoaderService _loaderService = LocaleLoaderService();
  final EntryValidatorService _validatorService = EntryValidatorService();

  LocaleDocument _document = LocaleDocument(
    meta: const LocaleMeta(
      locale: 'fa',
      direction: 'rtl',
      version: '0.1.0',
      isSource: true,
    ),
    entries: {
      'core.actions.save': const TranslationEntry(
        value: 'ذخیره',
        description: 'متن دکمه ذخیره',
        status: EntryStatus.approved,
      ),
      'auth.login.welcome_user': const TranslationEntry(
        value: 'خوش آمدید، {name}',
        description: 'پیام خوش‌آمدگویی پس از ورود',
        params: ['name'],
        status: EntryStatus.needsReview,
      ),
    },
  );

  List<AccessToken> _tokens = const [];
  bool _loadingAsset = false;

  Future<void> _loadFaFromAssets() async {
    setState(() => _loadingAsset = true);
    try {
      final doc = await _loaderService.loadLocaleAsset(
        'assets/locales/fa.json',
      );
      if (!mounted) return;
      setState(() {
        _document = doc;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('فایل assets/locales/fa.json بارگذاری شد.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('خطا در خواندن فایل: $e')));
    } finally {
      if (mounted) {
        setState(() => _loadingAsset = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final issues = _validatorService.validateDocument(_document);
    final totalEntries = _document.entries.length;
    final approvedCount = _document.entries.values
        .where((e) => e.status == EntryStatus.approved)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('واژ — فضای کاری مدیریت زبان'),
        actions: [
          IconButton(
            tooltip: 'تغییر جهت RTL / LTR',
            onPressed: widget.onToggleDirection,
            icon: const Icon(Icons.swap_horiz),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'زبان فعال: ${_document.meta.locale} | نسخه: ${_document.meta.version}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'تعداد کلیدها: $totalEntries | تاییدشده: $approvedCount | خطا/هشدار: ${issues.length}',
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: _loadingAsset ? null : _loadFaFromAssets,
                  icon: const Icon(Icons.file_open),
                  label: const Text('خواندن از assets/locales/fa.json'),
                ),
                FilledButton.icon(
                  onPressed: () async {
                    final updated = await Navigator.push<LocaleDocument>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EntriesScreen(document: _document),
                      ),
                    );
                    if (updated != null) {
                      setState(() => _document = updated);
                    }
                  },
                  icon: const Icon(Icons.translate),
                  label: const Text('مدیریت کلیدها و ترجمه‌ها'),
                ),
                OutlinedButton.icon(
                  onPressed: () async {
                    final updatedTokens =
                        await Navigator.push<List<AccessToken>>(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TokensScreen(initialTokens: _tokens),
                          ),
                        );
                    if (updatedTokens != null) {
                      setState(() => _tokens = updatedTokens);
                    }
                  },
                  icon: const Icon(Icons.key),
                  label: Text(
                    'توکن‌ها (${_tokens.where((t) => !t.isRevoked).length})',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
