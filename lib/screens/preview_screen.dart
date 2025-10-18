import 'dart:io';
import 'dart:convert'; // Required for jsonDecode and JsonEncoder
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';

class PreviewScreen extends StatefulWidget {
  final File imageFile;
  final String apiUrl; // Flask API URL

  const PreviewScreen({
    super.key,
    required this.imageFile,
    required this.apiUrl,
  });

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  bool isLoading = false;
  // State to hold the pretty-printed JSON string for display
  String? prettyJsonData; 
  // State to hold the structured map for saving/exporting
  Map<String, dynamic>? structuredData; 

  // Function to simulate saving the JSON data
 void _saveJson() async { // ✅ Changed to async
    if (structuredData != null) {
      try {
        // Get the opened Box
        final box = Hive.box('extractionsBox');
        
        // Create a record to save. A good key would be a timestamp.
        // We'll store the Map<String, dynamic> directly.
        await box.add({
          'timestamp': DateTime.now().toIso8601String(),
          'data': structuredData, 
          // You could also store the image path if needed: 'imagePath': widget.imageFile.path,
        });

        // Show a confirmation message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('JSON data saved successfully to local storage (Hive)!')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving to Hive: $e')),
        );
        debugPrint('Hive Save Error: $e');
      }
    }
  }

  Future<void> _extractText() async {
    setState(() {
      isLoading = true;
      prettyJsonData = null; // Reset previous result
      structuredData = null;
    });

    try {
      var request = http.MultipartRequest('POST', Uri.parse(widget.apiUrl));
      request.files.add(await http.MultipartFile.fromPath('file', widget.imageFile.path));

      var response = await request.send();
      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        
        // ✅ Correctly parse the JSON data from the server response
        final Map<String, dynamic> data = jsonDecode(responseBody); 

        setState(() {
          structuredData = data;
          // Pretty-print the actual extracted data for display
          prettyJsonData = const JsonEncoder.withIndent('  ').convert(data); 
        });
        
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to extract data. Status: ${response.statusCode}')),
        );
      }
    } on FormatException catch (e) {
      // Handles cases where the server returns non-JSON or invalid JSON
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: Failed to decode JSON response. $e')),
      );
    } 
    catch (e) {
      // Handles general network errors (e.g., server unreachable)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Connection Error: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Image Preview
        Expanded(
          // Allocate space: more if no JSON is displayed, less if JSON is present
          flex: prettyJsonData == null ? 2 : 1, 
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(widget.imageFile, fit: BoxFit.cover, width: double.infinity),
            ),
          ),
        ),

        // 2. Extracted JSON Data (Scrollable)
        if (prettyJsonData != null)
          Expanded( 
            flex: 2, // Give more space to the JSON content
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: SingleChildScrollView(
                child: SingleChildScrollView( // Allows horizontal scrolling for long lines
                  scrollDirection: Axis.horizontal,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      prettyJsonData!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

        // 3. Buttons (Row)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              // Show Save button only if JSON is ready
              if (prettyJsonData != null)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _saveJson, // Calls the saving function
                    icon: const Icon(Icons.save),
                    label: const Text("Save JSON"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF4CA9FF),
                      side: const BorderSide(
                        color: Color(0xFF4CA9FF),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              if (prettyJsonData != null)
                const SizedBox(width: 12),

              // Extract/Analyze Button (takes full width if Save is hidden)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: isLoading ? null : _extractText,
                  style: ElevatedButton.styleFrom(
                    // Change color to indicate success state and prevent accidental re-extract
                    backgroundColor: prettyJsonData != null ? const Color(0xFF4CA9FF) : const Color(0xFF4CA9FF), 
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  icon: isLoading ? const SizedBox() : Icon(prettyJsonData != null ? Icons.refresh : Icons.text_fields, color: Colors.white,),
                  label: isLoading
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                            SizedBox(width: 12),
                            Text("Analyzing document...", style: TextStyle(color: Colors.white)),
                          ],
                        )
                      : Text(prettyJsonData != null ? "Re-Extract" : "Extract Text", style: const TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}