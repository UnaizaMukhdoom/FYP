// lib/screens/selfie_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SelfieScreen extends StatefulWidget {
  const SelfieScreen({super.key});
  @override
  State<SelfieScreen> createState() => _SelfieScreenState();
}

class _SelfieScreenState extends State<SelfieScreen> {
  final _picker = ImagePicker();
  XFile? _picked;
  Future<void> _pick(ImageSource src) async {
    final x = await _picker.pickImage(source: src, maxWidth: 1200, maxHeight: 1200, imageQuality: 92);
    if (x != null) {
      setState(() => _picked = x);
      // Navigate to ResultScreen with the image path
      Navigator.pushNamed(
        context,
        '/result',
        arguments: {
          'path': x.path,
          'pred': 'light', // Default prediction, will be updated by API
        },
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final has = _picked != null;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF5D74FF), Color(0xFF1B1B1B)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 8),
                const Text('Looking good!',
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 24),
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 260,
                          height: 260,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(colors: [Colors.black87, Colors.black54]),
                            boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 40)],
                          ),
                        ),
                        ClipOval(
                          child: has
                              ? Image.file(File(_picked!.path), width: 240, height: 240, fit: BoxFit.cover)
                              : Container(
                            width: 240,
                            height: 240,
                            color: Colors.black26,
                            child: const Icon(Icons.person, color: Colors.white38, size: 96),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: has
                        ? () => Navigator.pushNamed(
                            context,
                            '/result',
                            arguments: {
                              'path': _picked!.path,
                              'pred': 'light',
                            },
                          )
                        : () => _pick(ImageSource.camera),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(has ? "Let's start ➜" : 'Take a selfie'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => _pick(ImageSource.gallery),
                  child: const Text('Retake the photo',
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}