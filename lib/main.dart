import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // NOTE: In a real project using Flutter CLI, you would run:
  // `flutterfire configure` to generate firebase_options.dart and use it here.
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase init failed without options, trying anonymous options: $e');
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
           apiKey: 'dummy_api_key',
           appId: '1:1234567890:web:dummy',
           messagingSenderId: 'dummy_sender_id',
           projectId: 'dummy_project',
        ),
      );
    } catch (e2) {
      debugPrint('Fallback Firebase init also failed: $e2');
    }
  }
  
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint('.env file not found, fallback to mocked env setup');
  }

  runApp(const ProviderScope(child: PlacifyApp()));
}
