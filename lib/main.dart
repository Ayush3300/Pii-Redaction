import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'data/mock_data.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/preview_screen.dart';
import 'screens/results_screen.dart';
import 'widgets/bottom_nav.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main () async {
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Open a Box (a container for data) where we will store the extractions
  await Hive.openBox('extractionsBox');
  runApp(const MedExtractApp());
}

class MedExtractApp extends StatefulWidget {
  const MedExtractApp({super.key});

  @override
  State<MedExtractApp> createState() => _MedExtractAppState();
}

class _MedExtractAppState extends State<MedExtractApp> {
  String currentScreen = 'home';
  String activeTab = 'home';
  File? selectedImage;
  bool isLoading = false;
  String url = "http://10.25.10.147:5000/extract";

  final ImagePicker _picker = ImagePicker();

  // ---- Pick Image (Camera or Gallery) ----
  Future<void> handleImageSelect(String source) async {
    final pickedFile = await _picker.pickImage(
      source: source == 'camera' ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
        currentScreen = 'preview';
      });
    }
  }

  // ---- Simulated Text Extraction ----
  Future<void> handleExtractText() async {
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // simulate processing delay
    setState(() {
      isLoading = false;
      currentScreen = 'results';
    });
  }

  // ---- Bottom Tab Change ----
  void handleTabChange(String tab) {
    setState(() {
      activeTab = tab;
      if (tab == 'home') {
        currentScreen = 'home';
        selectedImage = null;
      } else {
        currentScreen = 'history';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (currentScreen) {
      case 'preview':
        // Prevent crash if user navigates without selecting image
        if (selectedImage == null) {
          screen = const Center(child: Text("No image selected."));
        } else {
          screen = PreviewScreen(
            imageFile: selectedImage!,
            apiUrl: url,
          );
        }
        break;

      case 'results':
        screen = ResultsScreen(
          extractedText: mockExtractedText,
          extractedData: mockExtractedData,
        );
        break;

      case 'history':
        screen = const HistoryScreen();
        break;

      default:
        screen = HomeScreen(onImageSelect: handleImageSelect);
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedExtract',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF4CA9FF),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "MedExtract",
            style: TextStyle(color: Color(0xFF4CA9FF)),
          ),
          centerTitle: true,
        ),
        body: screen,
        bottomNavigationBar:
            BottomNav(activeTab: activeTab, onTabChange: handleTabChange),
      ),
    );
  }
}
