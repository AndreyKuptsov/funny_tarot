import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funny_tarot/core/app.dart';
import 'package:funny_tarot/features/tarot/cubit/tarot_card_cubit.dart';
import 'package:funny_tarot/features/tarot/data/tarot_state.dart';

class PredictionConsole extends StatelessWidget {
  const PredictionConsole({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TarotCubit, TarotState>(
      builder: (context, state) {
        if (state.prediction.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: kTerminalGreen),
            ),
            child: const Text(
              '>> AWAITING CARD ANALYSIS...',
              style: TextStyle(color: kTerminalGreen),
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(border: Border.all(color: kTerminalGreen)),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Text(
              state.prediction,
              style: const TextStyle(color: kTerminalGreen, height: 1.4),
            ),
          ),
        );
      },
    );
  }
}
