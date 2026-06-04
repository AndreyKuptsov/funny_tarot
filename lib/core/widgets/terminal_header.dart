import 'package:flutter/material.dart';
import 'package:funny_tarot/features/tarot/presentation/widgets/api_key_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funny_tarot/core/app.dart';

class TerminalHeader extends StatelessWidget {
  const TerminalHeader({super.key});

  Future<void> _resetKey(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('gigachat_auth_token');

    if (!context.mounted) return;

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const ApiKeyScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: kTerminalDark,
        border: Border.all(color: kTerminalGreen, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: const Text(
              'FUNNY TAROT v0.1 // PROTOCOL_INIT',
              style: TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: kTerminalGreen,
              ),
            ),
          ),

          GestureDetector(
            onTap: () => _resetKey(context),
            child: const Text(
              '[ X_RESET_CORE ]',
              style: TextStyle(
                fontFamily: 'monospace',
                color: Colors.redAccent,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
