import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FloatingFoodBackground extends StatelessWidget {
  const FloatingFoodBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        _FloatingEmoji(emoji: '🥑', size: 80, left: 0.1, top: 0.15, duration: 6),
        _FloatingEmoji(emoji: '🍳', size: 60, left: 0.8, top: 0.1, duration: 7, delay: 1),
        _FloatingEmoji(emoji: '🫐', size: 40, left: 0.6, top: 0.25, duration: 5, delay: 2),
        _FloatingEmoji(emoji: '🥗', size: 90, left: 0.05, top: 0.55, duration: 8, delay: 0.5),
        _FloatingEmoji(emoji: '🥩', size: 70, left: 0.85, top: 0.6, duration: 6.5, delay: 1.5),
        _FloatingEmoji(emoji: '🍎', size: 50, left: 0.4, top: 0.85, duration: 6),
        _FloatingEmoji(emoji: '🥥', size: 60, left: 0.7, top: 0.4, duration: 7.5, delay: 3),
        _FloatingEmoji(emoji: '🥪', size: 55, left: 0.2, top: 0.4, duration: 6.8, delay: 2.5),
      ],
    );
  }
}

class _FloatingEmoji extends StatelessWidget {
  final String emoji;
  final double size;
  final double left;
  final double top;
  final double duration;
  final double delay;

  const _FloatingEmoji({
    required this.emoji,
    required this.size,
    required this.left,
    required this.top,
    required this.duration,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Positioned(
      left: left * screenWidth,
      top: top * screenHeight,
      child: Opacity(
        opacity: 0.4, // Subtler for onboarding background
        child: Text(
          emoji,
          style: TextStyle(
            fontSize: size,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 15,
                offset: const Offset(0, 10),
              ),
            ],
          ),
        ),
      )
      .animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(
        begin: 0,
        end: -20,
        duration: duration.seconds,
        curve: Curves.easeInOut,
        delay: delay.seconds,
      )
      .rotate(
        begin: 0,
        end: 0.05,
        duration: duration.seconds,
        curve: Curves.easeInOut,
        delay: delay.seconds,
      ),
    );
  }
}
