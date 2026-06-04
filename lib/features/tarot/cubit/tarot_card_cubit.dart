import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funny_tarot/features/tarot/data/tarot_card.dart';
import 'package:funny_tarot/dio/api_client.dart';
import 'package:funny_tarot/features/tarot/data/tarot_state.dart';

class TarotCubit extends Cubit<TarotState> {
  final ApiClient api;

  TarotCubit(this.api) : super(TarotState(drawnCards: []));

  Future<void> drawCards() async {
    final cards = _pickCards();

    emit(state.copyWith(drawnCards: cards, prediction: ''));

    final result = await api.generatePrediction(cards);

    emit(state.copyWith(prediction: result));
  }

  List<TarotCard> _pickCards() {
    final shuffled = List<TarotCard>.from(majorArcana)..shuffle();
    return shuffled.take(3).toList();
  }
}
