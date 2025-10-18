import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final Function(String) onImageSelect;
  const HomeScreen({super.key, required this.onImageSelect});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Medical Document Analyzer",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4CA9FF))),
            const SizedBox(height: 8),
            const Text("Extract and redact sensitive information securely.",
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => onImageSelect('camera'),
              icon: const Icon(Icons.camera_alt),
              label: const Text("Capture from Camera"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4CA9FF),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => onImageSelect('gallery'),
              icon: const Icon(Icons.image),
              label: const Text("Pick from Gallery"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4CA9FF),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
