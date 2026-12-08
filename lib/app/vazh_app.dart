// lib/app/vazh_app.dart
import 'package:flutter/material.dart';
import '../screens/workspace_screen.dart';

class VazhApp extends StatefulWidget {
  const VazhApp({super.key});

  @override
  State<VazhApp> createState() => _VazhAppState();
}

class _VazhAppState extends State<VazhApp> {
  TextDirection _textDirection = TextDirection.rtl;

  void _toggleDirection() {
    setState(() {
      _textDirection = _textDirection == TextDirection.rtl
          ? TextDirection.ltr
          : TextDirection.rtl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vazh — واژ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E56A0)),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: _textDirection,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: WorkspaceScreen(
        textDirection: _textDirection,
        onToggleDirection: _toggleDirection,
      ),
    );
  }
}
