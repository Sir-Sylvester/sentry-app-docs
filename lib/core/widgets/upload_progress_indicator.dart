import 'package:flutter/material.dart';

class UploadProgressIndicator extends StatelessWidget {
  final double progress;
  final Color? color;
  final double size;
  final String? label;

  const UploadProgressIndicator({
    super.key,
    required this.progress,
    this.color,
    this.size = 80.0,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = color ?? Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Progress indicator
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 6.0,
                backgroundColor: themeColor.withOpacity(0.2),
                color: themeColor,
              ),

              // Percentage text
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: size * 0.25,
                  fontWeight: FontWeight.bold,
                  color: themeColor,
                ),
              ),
            ],
          ),
        ),

        // Optional label
        if (label != null) ...[
          const SizedBox(height: 8),
          Text(
            label!,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ],
    );
  }
}
