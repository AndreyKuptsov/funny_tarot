import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funny_tarot/core/app.dart';

class ApiKeyScreen extends StatefulWidget {
  const ApiKeyScreen({super.key});

  @override
  State<ApiKeyScreen> createState() => _ApiKeyScreenState();
}

class _ApiKeyScreenState extends State<ApiKeyScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkSavedKey();
  }

  Future<void> _checkSavedKey() async {
    final prefs = await SharedPreferences.getInstance();
    final savedKey = prefs.getString('gigachat_auth_token');

    if (savedKey != null && savedKey.length > 20) {
      _navigateToApp(savedKey);
    } else {
      setState(() => _isLoading = false);
    }
  }

  void _saveAndProceed() async {
    final key = _controller.text.trim();
    if (key.isEmpty || key.length < 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('КРИТИЧЕСКАЯ ОШИБКА: НЕВЕРНЫЙ ФОРМАТ ТОКЕНА GIGACHAT'),
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('gigachat_auth_token', key);
    _navigateToApp(key);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF00FF41)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '>> GIGACHAT CORE AUTH REQUIRED.\n>> ENTER YOUR AUTH_TOKEN (BASE64):',
              style: TextStyle(
                fontFamily: 'monospace',
                color: Color(0xFF00FF41),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              maxLines: 2,
              style: const TextStyle(
                fontFamily: 'monospace',
                color: Color(0xFF00FF41),
                fontSize: 12,
              ),
              decoration: const InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00FF41)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00FF41), width: 2),
                ),
                hintText:
                    'Paste your Client Secret / Auth Token string here...',
                hintStyle: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: _saveAndProceed,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF00FF41), width: 2),
                ),
                child: const Text(
                  '[ INIT_CORE_CONNECTION ]',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00FF41),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToApp(String key) {
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => My_App(apiKey: key)));
  }
}
