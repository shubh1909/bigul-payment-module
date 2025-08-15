import 'package:flutter/material.dart';

class AppColors {
  static const Color secondaryColor = Color(0xFF231F20);
  static const Color primaryColor = Color(0xFF5367FC);
  static const LinearGradient claimButtonGradient = LinearGradient(
    begin: Alignment(-0.13, -1.0),
    end: Alignment(1.0, 1.0),
    colors: [
      Color(0xFF5367FC),
      Color(0xFF4E6FF7),
      Color(0xFF00E8B0),
    ],
    stops: [0.0, 0.32, 1.0],
  );
}
