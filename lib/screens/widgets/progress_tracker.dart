// lib/screens/widgets/progress_tracker.dart
import 'package:flutter/material.dart';

class ProgressTracker extends StatelessWidget {
  final double progressPercent; // 0.0 to 1.0

  const ProgressTracker({super.key, required this.progressPercent});

  String _messageFor(double p) {
    if (p >= 1.0) return "Ready for adventure! 🎉";
    if (p >= 0.75) return "Almost done! 🔥";
    if (p >= 0.50) return "Halfway there! 💪";
    if (p >= 0.25) return "Great start! 🚀";
    return "Let's begin your journey!";
  }

  @override
  Widget build(BuildContext context) {
    final percentInt = (progressPercent * 100).clamp(0, 100).toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Your Progress: $percentInt%",
          style: TextStyle(
            color: Colors.deepPurple[800],
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        // Animated progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 14,
            decoration: BoxDecoration(color: Colors.deepPurple[100]),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barWidth = constraints.maxWidth * progressPercent;
                return Stack(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOutBack,
                      width: barWidth,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _messageFor(progressPercent),
            key: ValueKey(_messageFor(progressPercent)),
            style: TextStyle(
              color: Colors.deepPurple[700],
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
