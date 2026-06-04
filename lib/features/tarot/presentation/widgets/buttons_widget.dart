import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funny_tarot/core/app.dart';
import 'package:funny_tarot/features/tarot/cubit/tarot_card_cubit.dart';

class ButtonsWidget extends StatelessWidget {
  const ButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<TarotCubit>().drawCards();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: kTerminalDark,
          border: Border.all(color: kTerminalGreen, width: 2),
        ),
        child: const Text(
          '[ INITIALIZE DECRYPT / DRAW CARDS ]',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'monospace',
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: kTerminalGreen,
          ),
        ),
      ),
    );
  }
}
