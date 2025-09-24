import 'package:first_app/core/utils/app_styles.dart';
import 'package:first_app/core/utils/colors.dart';
import 'package:flutter/material.dart';

AppBar buildAppBar({required bool isHome, required context}) {
  return AppBar(
    // automaticallyImplyLeading: !isHome,
    leading: !isHome
        ? IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.green,
            ),
          )
        : null,
    backgroundColor: Colors.white,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'BMI',
          style: AppStyles.styleSemiBold32.copyWith(
            color: yellowColor,
          ),
        ),
        Text(
          ' Calculator',
          style: AppStyles.styleSemiBold32.copyWith(
            color: greenColor,
          ),
        ),
      ],
    ),
  );
}
