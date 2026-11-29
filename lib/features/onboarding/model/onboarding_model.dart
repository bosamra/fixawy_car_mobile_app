import 'package:flutter/material.dart';

class OnboardingModel {
  final String title;
  final String description;
  final String buttonText;
  final String imagePath;
  final IconData fallbackIcon;
  final double aspectRatio;
  final bool heroGradient;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.buttonText,
    required this.imagePath,
    required this.fallbackIcon,
    required this.aspectRatio,
    this.heroGradient = false,
  });
}
