import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_colors.dart';

class CalcButton extends StatelessWidget {
  final String text;
  final Color? color;
  final Color textColor;
  final int flex;
  final VoidCallback onPressed;

  const CalcButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor = AppColors.primaryText,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: SizedBox.expand(
          child: ElevatedButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onPressed();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color ?? AppColors.buttonSurface,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ).copyWith(
              overlayColor: WidgetStateProperty.all(
                Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final shortestSide = constraints.biggest.shortestSide;
                // If it's an icon-like character (like backspace), we can scale it
                final fontSize = (shortestSide * 0.35).clamp(18.0, 26.0);

                return text == '⌫' 
                  ? Icon(Icons.backspace_outlined, color: textColor, size: fontSize)
                  : Text(
                  text,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
