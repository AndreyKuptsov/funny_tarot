import 'dart:math';
import 'package:flutter/material.dart';

class MatrixEffect extends StatefulWidget {
  const MatrixEffect({super.key});

  @override
  State<MatrixEffect> createState() => _MatrixEffectState();
}

class _MatrixEffectState extends State<MatrixEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<MatrixColumn> _columns;
  final Random _random = Random();
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  void _initializeColumns(Size size) {
    const double fontSize = 14.0;
    final int columnCount = (size.width / fontSize).floor();

    _columns = List.generate(columnCount, (index) {
      return MatrixColumn(
        xPosition: index * fontSize,
        yPosition: _random.nextDouble() * -size.height,
        speed: _random.nextDouble() * 4 + 2,
        maxLength: _random.nextInt(15) + 8,
        fontSize: fontSize,
      );
    });
    _isInitialized = true;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size size = Size(constraints.maxWidth, constraints.maxHeight);

        if (!_isInitialized) {
          _initializeColumns(size);
        }

        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            for (var column in _columns) {
              column.update(size.height);
            }
            return CustomPaint(
              size: size,
              painter: MatrixPainter(columns: _columns),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class MatrixColumn {
  final double xPosition;
  double yPosition;
  final double speed;
  final int maxLength;
  final double fontSize;
  final List<String> characters = [];
  final Random _random = Random();

  static const String _chars = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZコンニチハ';

  MatrixColumn({
    required this.xPosition,
    required this.yPosition,
    required this.speed,
    required this.maxLength,
    required this.fontSize,
  }) {
    _generateCharacters();
  }

  void _generateCharacters() {
    characters.clear();
    for (int i = 0; i < maxLength; i++) {
      characters.add(_chars[_random.nextInt(_chars.length)]);
    }
  }

  void update(double maxHeight) {
    yPosition += speed;
    if (yPosition - (maxLength * fontSize) > maxHeight) {
      yPosition = _random.nextDouble() * -200;
      _generateCharacters();
    }
    if (_random.nextDouble() < 0.1) {
      characters[_random.nextInt(maxLength)] =
          _chars[_random.nextInt(_chars.length)];
    }
  }
}

class MatrixPainter extends CustomPainter {
  final List<MatrixColumn> columns;
  final TextPainter _textPainter = TextPainter(
    textDirection: TextDirection.ltr,
  );

  MatrixPainter({required this.columns});

  @override
  void paint(Canvas canvas, Size size) {
    final paintBackground = Paint()..color = Colors.black;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paintBackground,
    );

    for (var column in columns) {
      for (int i = 0; i < column.characters.length; i++) {
        final double characterY = column.yPosition - (i * column.fontSize);

        if (characterY < 0 || characterY > size.height) continue;

        Color charColor;
        if (i == 0) {
          charColor = Colors.white;
        } else {
          // Чем дальше символ от головы, тем он прозрачнее
          double opacity = 1.0 - (i / column.maxLength);
          charColor = Colors.greenAccent.withOpacity(opacity.clamp(0.0, 1.0));
        }

        _textPainter.text = TextSpan(
          text: column.characters[i],
          style: TextStyle(
            color: charColor,
            fontSize: column.fontSize,
            fontFamily: 'monospace',
            fontWeight: i == 0 ? FontWeight.bold : FontWeight.normal,
            shadows: i == 0
                ? [const Shadow(color: Colors.white, blurRadius: 10)]
                : null,
          ),
        );

        _textPainter.layout();
        _textPainter.paint(canvas, Offset(column.xPosition, characterY));
      }
    }
  }

  @override
  bool shouldRepaint(covariant MatrixPainter oldDelegate) => true;
}
