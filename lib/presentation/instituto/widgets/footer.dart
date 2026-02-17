import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[800],
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Text(
          '© 2023 Instituto Mexicano Tepeaca. Todos los derechos reservados.',
          style: GoogleFonts.alfaSlabOne(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}