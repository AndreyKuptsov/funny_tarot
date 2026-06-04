import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:funny_tarot/features/tarot/data/tarot_card.dart';

class ApiClient {
  final String _gigachatKey;
  late final Dio dio;
  String? _accessToken;
  int? _tokenExpiresAt;

  ApiClient(this._gigachatKey) {
    dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
  }
  String _generateUuidV4() {
    final random = Random();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0F) | 0x40;
    bytes[8] = (bytes[8] & 0x3F) | 0x80;

    final buffer = StringBuffer();
    for (int i = 0; i < bytes.length; i++) {
      if (i == 4 || i == 6 || i == 8 || i == 10) buffer.write('-');
      buffer.write(bytes[i].toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  Future<String> _getValidToken() async {
    final now = DateTime.now().millisecondsSinceEpoch;

    if (_accessToken != null &&
        _tokenExpiresAt != null &&
        now < (_tokenExpiresAt! - 60000)) {
      return _accessToken!;
    }

    try {
      final response = await dio.post(
        "https://ngw.devices.sberbank.ru:9443/api/v2/oauth",
        data: "scope=GIGACHAT_API_PERS",
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            "Authorization": "Bearer $_gigachatKey",
            "RqUID": _generateUuidV4(),
          },
        ),
      );

      _accessToken = response.data["access_token"];
      _tokenExpiresAt = response.data["expires_at"];
      return _accessToken!;
    } catch (e) {
      throw Exception("Ошибка авторизации в шлюзе Сбера: $e");
    }
  }

  String buildPrompt(List<TarotCard> cards) {
    final cardsText = cards
        .map((card) {
          return '''
Название: ${card.name}
Описание: ${card.vibe}
Смысл: ${card.meaning}
''';
        })
        .join('\n\n');

    return '''
Ты циничный AI-оракул.

У тебя 2 задачи:
1) КРАТКО РАЗОБРАТЬ КАЖДУЮ КАРТУ (1-2 предложения)
2) ДАТЬ ОБЩЕЕ ПРЕДСКАЗАНИЕ (3-5 предложений)

ФОРМАТ ОТВЕТА СТРОГО:

РАЗБОР КАРТ:
- Карта 1: ...
- Карта 2: ...
- Карта 3: ...

ПРЕДСКАЗАНИЕ:
...

КАРТЫ:
$cardsText
''';
  }

  Future<String> generatePrediction(List<TarotCard> cards) async {
    final prompt = buildPrompt(cards);
    final token = await _getValidToken();

    try {
      final response = await dio.post(
        "https://gigachat.devices.sberbank.ru/api/v1/chat/completions",
        data: jsonEncode({
          "model": "GigaChat",
          "messages": [
            {"role": "user", "content": prompt},
          ],
          "temperature": 0.7,
          "max_tokens": 800,
        }),
        options: Options(
          contentType: Headers.jsonContentType,
          headers: {"Authorization": "Bearer $token"},
        ),
      );

      final List choices = response.data["choices"];
      if (choices.isNotEmpty) {
        return choices.first["message"]["content"];
      }

      throw Exception("Матрица вернула пустой массив ответов.");
    } catch (e) {
      throw Exception("Критический сбой дешифрации GigaChat: $e");
    }
  }
}
