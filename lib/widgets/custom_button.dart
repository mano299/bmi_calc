import 'package:first_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 70,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: const Color(0xFF65B741),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x1E000000),
            blurRadius: 3,
            offset: Offset(1, 2),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 111,
            top: 19,
            child: Center(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppStyles.styleSemiBold32.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
