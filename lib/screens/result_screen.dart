// lib/screens/result_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, dynamic>? results;

  const ResultScreen({super.key, this.results});

  Map<String, List<Color>> _palette(String pred) {
    switch (pred) {
      case 'dark':
        return {'Primary': [const Color(0xFF4E342E), const Color(0xFF3E2723), const Color(0xFF37474F)]};
      case 'mid-dark':
        return {'Primary': [const Color(0xFF6D4C41), const Color(0xFF455A64), const Color(0xFF5D6D7E)]};
      case 'mid-light':
        return {'Primary': [const Color(0xFFD7BFAE), const Color(0xFFC1A192), const Color(0xFFB0BEC5)]};
      default:
        return {'Primary': [const Color(0xFFFFE0B2), const Color(0xFFFFF3E0), const Color(0xFFE0F7FA)]};
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get arguments passed through route if not provided in constructor
    final args = results ?? (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?);

    if (args == null) {
      return const Scaffold(
        body: Center(
          child: Text('No results available'),
        ),
      );
    }

    final String path = (args['path'] ?? '') as String;
    final String pred = (args['pred'] ?? 'light') as String;
    final pal = _palette(pred);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal color result'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF5D74FF), Color(0xFF1B1B1B)]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 72,
                  backgroundImage: path.isNotEmpty ? FileImage(File(path)) : null,
                  backgroundColor: Colors.black26,
                ),
                const SizedBox(height: 16),
                const Text('Your Color Type', style: TextStyle(color: Colors.white70, fontSize: 14)),
                Text(_title(pred), style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 16),
                Row(
                  children: pal.values.first
                      .map((c) => Expanded(
                    child: Container(
                      height: 16,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(8)),
                    ),
                  ))
                      .toList(),
                ),
                const SizedBox(height: 24),
                _kv('Eye color', '—'),
                _kv('Hair color', '—'),
                _kv('Undertone', pred.contains('dark') ? 'Olive' : 'Neutral'),
                _kv('Skin tone', pred.replaceAll('-', ' ')),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/selfie'),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Retake'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      child: const Icon(Icons.arrow_forward),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _title(String p) => {
    'dark': 'Deep / Dark',
    'mid-dark': 'Soft Autumn (mid-dark)',
    'mid-light': 'Soft Spring (mid-light)',
    'light': 'Light / Fair',
  }[p] ?? p;

  Widget _kv(String k, String v) => Container(
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
    child: Row(
      children: [
        Expanded(child: Text(k, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600))),
        Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ],
    ),
  );
}