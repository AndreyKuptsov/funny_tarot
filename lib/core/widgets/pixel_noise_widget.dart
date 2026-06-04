import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:funny_tarot/core/app.dart';

class PixelNoiseWidget extends StatefulWidget {
  const PixelNoiseWidget({super.key});

  @override
  State<PixelNoiseWidget> createState() => _PixelNoiseWidgetState();
}

class _PixelNoiseWidgetState extends State<PixelNoiseWidget> {
  late Timer _timer;
  final Random _random = Random();
  final String _chars = r'@#$%&X01!?§*Æ';
  late List<String> _grid;

  @override
  void initState() {
    super.initState();
    _grid = List.generate(24, (_) => _chars[_random.nextInt(_chars.length)]);
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (mounted) {
        setState(() {
          _grid = List.generate(
            24,
            (_) => _chars[_random.nextInt(_chars.length)],
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(6),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: _grid.length,
        itemBuilder: (_, index) => Center(
          child: Text(
            _grid[index],
            style: const TextStyle(
              color: kTerminalGreen,
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
