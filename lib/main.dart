import 'package:flutter/material.dart';
import 'views/home_view.dart';
import 'providers/show.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Import

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await dotenv.load(fileName: ".env"); // تحميل الملف
  runApp(
    ChangeNotifierProvider(create: (_) => MovieProvider(), child: const SceneAndPage()),
  );
}

class SceneAndPage extends StatelessWidget {
  const SceneAndPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Scene & Page',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const HomeView(),
    );
  }
}
