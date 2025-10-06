import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CoffeeHeader extends StatelessWidget {
  final double iconSize;
  final double spacing;
  final TextAlign textAlign;
  const CoffeeHeader({
    super.key,
    this.iconSize = 48,
    this.spacing = 12,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.coffee, color: const Color(0xFFB98068), size: iconSize),
        SizedBox(height: spacing),
        Text(
          'COFFEE TASTE!',
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
          ),
          textAlign: textAlign,
        ),
      ],
    );
  }
}
