// lib/screens/entries_screen.dart
import 'package:flutter/material.dart';
import '../models/locale_document.dart';
import '../models/translation_entry.dart';
import '../widgets/status_badge.dart';
import 'entry_editor_screen.dart';

class EntriesScreen extends StatefulWidget {
  final LocaleDocument document;

  const EntriesScreen({super.key, required this.document});

  @override
  State<EntriesScreen> createState() => _EntriesScreenState();
}

class _EntriesScreenState extends State<EntriesScreen> {
  late LocaleDocument _doc;
  String _searchQuery = '';
  EntryStatus? _statusFilter;

  @override
  void initState() {
    super.initState();
    _doc = widget.document;
  }

  @override
  Widget build(BuildContext context) {
    final filteredEntries = _doc.entries.entries.where((item) {
      final matchesQuery =
          _searchQuery.isEmpty ||
          item.key.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.value.value.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus =
          _statusFilter == null || item.value.status == _statusFilter;
      return matchesQuery && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('کلیدها و ترجمه‌ها'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, _doc),
            child: const Text('بازگشت و اعمال'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result =
              await Navigator.push<MapEntry<String, TranslationEntry>>(
                context,
                MaterialPageRoute(builder: (_) => const EntryEditorScreen()),
              );
          if (result != null) {
            setState(() {
              final next = Map<String, TranslationEntry>.from(_doc.entries);
              next[result.key] = result.value;
              _doc = _doc.copyWith(entries: next);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'جستجو بر اساس کلید یا متن...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('همه'),
                  selected: _statusFilter == null,
                  onSelected: (_) => setState(() => _statusFilter = null),
                ),
                const SizedBox(width: 8),
                ...EntryStatus.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(status.labelFa),
                      selected: _statusFilter == status,
                      onSelected: (_) => setState(() => _statusFilter = status),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: filteredEntries.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = filteredEntries[index];
                return ListTile(
                  title: Text(item.key),
                  subtitle: Text(item.value.value),
                  trailing: StatusBadge(status: item.value.status),
                  onTap: () async {
                    final edited =
                        await Navigator.push<
                          MapEntry<String, TranslationEntry>
                        >(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EntryEditorScreen(
                              initialKey: item.key,
                              initialEntry: item.value,
                            ),
                          ),
                        );
                    if (edited != null) {
                      setState(() {
                        final next = Map<String, TranslationEntry>.from(
                          _doc.entries,
                        );
                        next.remove(item.key);
                        next[edited.key] = edited.value;
                        _doc = _doc.copyWith(entries: next);
                      });
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
