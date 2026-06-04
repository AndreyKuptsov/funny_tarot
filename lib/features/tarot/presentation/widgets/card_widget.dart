import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funny_tarot/core/app.dart';
import 'package:funny_tarot/features/tarot/cubit/tarot_card_cubit.dart';
import 'package:funny_tarot/features/tarot/data/tarot_state.dart';
import 'package:funny_tarot/core/widgets/pixel_noise_widget.dart';

class CardImagesWidget extends StatelessWidget {
  const CardImagesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TarotCubit, TarotState>(
      builder: (context, state) {
        final drawn = state.drawnCards;

        if (drawn.isEmpty) {
          return Container(
            decoration: BoxDecoration(
              color: kTerminalDark,
              border: Border.all(color: kTerminalGreen, width: 2),
            ),
            child: const Center(
              child: Text(
                '>> SYSTEM IDLE.\n>> AWAITING USER INPUT...',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'monospace', fontSize: 14),
              ),
            ),
          );
        }

        return Row(
          children: drawn.map((card) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: CryptoCardItem(key: ValueKey(card.id), card: card),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class CryptoCardItem extends StatefulWidget {
  final dynamic card;
  const CryptoCardItem({super.key, required this.card});

  @override
  State<CryptoCardItem> createState() => _CryptoCardItemState();
}

class _CryptoCardItemState extends State<CryptoCardItem> {
  bool _isRevealed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _isRevealed = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kTerminalDark,
        border: Border.all(color: kTerminalGreen, width: 2),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    'assets/images/${widget.card.id}.jpg',
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.none,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Text(
                        '[IMAGE_ERR]',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ),
                AnimatedOpacity(
                  opacity: _isRevealed ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 150),
                  child: const PixelNoiseWidget(),
                ),
              ],
            ),
          ),
          const Divider(color: kTerminalGreen, thickness: 2, height: 2),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 4),
            color: Colors.black,
            child: Text(
              widget.card.name.toUpperCase(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: kTerminalGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
