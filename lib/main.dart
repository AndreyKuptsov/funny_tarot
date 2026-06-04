import 'package:flutter/material.dart';
import 'package:funny_tarot/features/tarot/presentation/widgets/api_key_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const FunnyTarotApp());
}

class FunnyTarotApp extends StatelessWidget {
  const FunnyTarotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CyberTarot',
      home: ApiKeyScreen(),
    );
  }
}
