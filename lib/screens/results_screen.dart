import 'dart:convert';
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ResultsScreen extends StatelessWidget {
  final String extractedText;
  final Map<String, dynamic> extractedData;

  const ResultsScreen({
    super.key,
    required this.extractedText,
    required this.extractedData,
  });

  void _copyText() {
    FlutterClipboard.copy(extractedText);
    Fluttertoast.showToast(
      msg: "Text copied to clipboard",
      gravity: ToastGravity.TOP,
    );
  }

  void _exportJSON() {
    String data = const JsonEncoder.withIndent('  ').convert(extractedData);
    Fluttertoast.showToast(
      msg: "JSON exported (simulated)",
      gravity: ToastGravity.TOP,
    );
    debugPrint(data);
  }


  @override
Widget build(BuildContext context) {
  final prettyJson = const JsonEncoder.withIndent('  ').convert(extractedData);

  return Scaffold(
    appBar: AppBar(
      title: const Text(
        "Extraction Results",
        style: TextStyle(color: Color(0xFF4CA9FF)),
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 0,
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Extracted Text",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4CA9FF),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              extractedText,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Extracted JSON",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4CA9FF),
            ),
          ),
          const SizedBox(height: 10),

          // ✅ Horizontal scroll for long JSON lines
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                prettyJson,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ✅ Buttons always visible after scrolling
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _copyText,
                  icon: const Icon(Icons.copy),
                  label: const Text("Copy Text"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4CA9FF),
                    side: const BorderSide(
                      color: Color(0xFF4CA9FF),
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _exportJSON,
                  icon: const Icon(Icons.download),
                  label: const Text("Export JSON"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CA9FF),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
