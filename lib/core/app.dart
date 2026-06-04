import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funny_tarot/dio/api_client.dart';
import 'package:funny_tarot/features/tarot/cubit/tarot_card_cubit.dart';
import 'package:funny_tarot/features/tarot/presentation/widgets/card_widget.dart';
import 'package:funny_tarot/core/widgets/effects/matrix_effect.dart';
import 'package:funny_tarot/features/tarot/presentation/widgets/buttons_widget.dart';
import 'package:funny_tarot/features/tarot/presentation/widgets/prediction_console.dart';
import 'package:funny_tarot/core/widgets/terminal_header.dart';

const Color kTerminalGreen = Color(0xFF00FF41);
const Color kTerminalDark = Color(0xDD000000);

class My_App extends StatelessWidget {
  final String apiKey;

  const My_App({super.key, required this.apiKey});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TarotCubit>(
      create: (context) => TarotCubit(ApiClient(apiKey)),
      child: Theme(
        data: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.transparent,
          textTheme: const TextTheme(
            bodyMedium: TextStyle(
              fontFamily: 'monospace',
              color: kTerminalGreen,
            ),
          ),
        ),
        child: Stack(
          children: [
            const MatrixEffect(),
            Scaffold(
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: const [
                      TerminalHeader(),
                      SizedBox(height: 12),
                      SizedBox(height: 260, child: CardImagesWidget()),
                      SizedBox(height: 12),
                      Expanded(child: PredictionConsole()),
                      SizedBox(height: 12),
                      ButtonsWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
