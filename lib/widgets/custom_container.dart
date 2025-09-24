import 'package:first_app/models/gender_model.dart';
import 'package:first_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.genderModel,
    required this.isChoosen,
  });
  final GenderModel genderModel;
  final bool isChoosen;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: genderModel.backgroundColor,
        boxShadow: [
          const BoxShadow(
            color: Color(0x19000000),
            blurRadius: 6,
            offset: Offset(0, 2),
            spreadRadius: 1,
          ),
        ],
        borderRadius: BorderRadius.circular(30),
        border: isChoosen
            ? Border.all(
                color: genderModel.genderColor, 
                width: 4,
              )
            : null, 
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            genderModel.gender,
            style: AppStyles.styleSemiBold32.copyWith(
              color: genderModel.genderColor,
            ),
          ),
          Image.asset(
            genderModel.image,
            width: 131.86,
            height: 140,
          ),
        ],
      ),
    );
  }
}
