import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final String img;
  final bool selected;
  final bool small;
  final double? cardWidth;
  final double? imgSize;
  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.img,
    required this.selected,
    this.small = false,
    this.cardWidth,
    this.imgSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardWidth ?? (small ? 140 : 160),
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF7B5C3E)
            : Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: imgSize != null ? imgSize! * 0.2 : 16),
          Container(
            width: imgSize ?? (small ? 60 : 80),
            height: imgSize ?? (small ? 60 : 80),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black26,
            ),
            child: Center(
              child: Image.asset(
                img,
                width: imgSize != null ? imgSize! * 0.6 : (small ? 36 : 48),
                height: imgSize != null ? imgSize! * 0.6 : (small ? 36 : 48),
              ),
            ),
          ),
          SizedBox(height: imgSize != null ? imgSize! * 0.2 : 12),
          Text(
            title,
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: small ? 15 : 17,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            price,
            style: GoogleFonts.montserrat(
              color: Color(0xFFD2A06E),
              fontWeight: FontWeight.w500,
              fontSize: small ? 14 : 16,
            ),
          ),
        ],
      ),
    );
  }
}
