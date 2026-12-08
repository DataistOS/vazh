// lib/screens/tokens_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/access_token.dart';
import '../services/token_service.dart';

class TokensScreen extends StatefulWidget {
  final List<AccessToken> initialTokens;

  const TokensScreen({super.key, required this.initialTokens});

  @override
  State<TokensScreen> createState() => _TokensScreenState();
}

class _TokensScreenState extends State<TokensScreen> {
  final TokenService _tokenService = TokenService();
  final TextEditingController _nameController = TextEditingController();
  late List<AccessToken> _tokens;
  TokenScope _selectedScope = TokenScope.readOnly;

  @override
  void initState() {
    super.initState();
    _tokens = List<AccessToken>.from(widget.initialTokens);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _addToken() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final created = _tokenService.createToken(
      name: name,
      scope: _selectedScope,
    );
    setState(() {
      _tokens.insert(0, created);
      _nameController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مدیریت توکن‌های دسترسی'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, _tokens),
            child: const Text('ذخیره و بازگشت'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'نام توکن (مثلاً Mobile App Prod)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<TokenScope>(
                  value: _selectedScope,
                  items: TokenScope.values
                      .map(
                        (s) =>
                            DropdownMenuItem(value: s, child: Text(s.labelFa)),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedScope = val);
                    }
                  },
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addToken,
                  child: const Text('ساخت توکن'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _tokens.length,
                itemBuilder: (context, index) {
                  final token = _tokens[index];
                  return Card(
                    child: ListTile(
                      title: Text(
                        '${token.name} (${token.scope.labelFa})',
                        style: TextStyle(
                          decoration: token.isRevoked
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(token.tokenValue),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'کپی توکن',
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: token.tokenValue),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('توکن کپی شد.')),
                              );
                            },
                            icon: const Icon(Icons.copy),
                          ),
                          IconButton(
                            tooltip: 'ابطال توکن',
                            onPressed: token.isRevoked
                                ? null
                                : () {
                                    setState(() {
                                      _tokens[index] = token.copyWith(
                                        isRevoked: true,
                                      );
                                    });
                                  },
                            icon: const Icon(Icons.block),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
