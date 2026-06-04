import 'package:funny_tarot/features/tarot/data/tarot_card.dart';

class TarotState {
  final List<TarotCard> drawnCards;
  final String prediction;

  TarotState({required this.drawnCards, this.prediction = ''});

  TarotState copyWith({List<TarotCard>? drawnCards, String? prediction}) {
    return TarotState(
      drawnCards: drawnCards ?? this.drawnCards,
      prediction: prediction ?? this.prediction,
    );
  }
}
