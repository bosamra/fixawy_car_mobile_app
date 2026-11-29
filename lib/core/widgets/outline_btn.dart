import 'package:flutter/material.dart';

import '../const/colors.dart';

class OutlineBtn extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const OutlineBtn(this.text, {super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: MyColors.dotActive, width: 1.5),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: MyColors.navy,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
