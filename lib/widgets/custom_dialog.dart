import 'package:first_app/core/utils/app_styles.dart';
import 'package:first_app/core/utils/colors.dart';
import 'package:first_app/models/result_dialog_info_model.dart';
import 'package:first_app/widgets/custom_button.dart';
import 'package:first_app/widgets/result_dialog_info.dart';
import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog(
      {super.key,
      required this.age,
      required this.weight,
      required this.height, required this.gender});
  final int age;
  final int weight;
  final double height;
  final String gender;

  @override
  Widget build(BuildContext context) {
    double bmi = weight / ((height / 100) * (height / 100));
    String status = '';
    double minWeight = 18.5 * ((height / 100) * (height / 100));
    double maxWeight = 24.9 * ((height / 100) * (height / 100));
    switch (bmi) {
      case < 18.5:
        status = 'UnderWeight';
        break;
      case >= 18.5 && < 24.9:
        status = 'Normal';
        break;
      case >= 25 && < 29.9:
        status = 'Over Weight';
        break;
      case >= 30 && < 34.9:
        status = 'Obesity class I';
        break;
      case >= 35 && < 39.9:
        status = 'Obesity class II';
        break;
      case >= 40:
        status = 'Obesity class III';
        break;
    }
    return Container(
      padding: EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 6,
            offset: Offset(0, 1),
            spreadRadius: 0,
          )
        ],
        color: Color(0xffF0F8EC),
      ),
      child: Column(
        children: [
          Text(
            'Your BMI:',
            style: AppStyles.styleMeduim16.copyWith(color: Colors.black),
          ),
          Text(
            '${bmi.toInt()}',
            style: AppStyles.styleBold64,
          ),
          Text(
            status,
            style: AppStyles.styleMeduim24.copyWith(color: greenColor),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Divider(
              height: 30,
              indent: 0.5,
              color: Color(0xffACACAC),
            ),
          ),
          ResultDialogInfo(
            resultDialogInfoModel: ResultDialogInfoModel(
              weight: weight,
              height: height,
              age: age,
              gender: 'Male',
            ),
          ),
          SizedBox(height: 15),
          Text(
            'Healthy weight for the height:',
            style: AppStyles.styleMeduim16.copyWith(color: Colors.black),
          ),
          SizedBox(height: 8),
          Text(
            '${minWeight.toStringAsFixed(1)} kg - ${maxWeight.toStringAsFixed(1)} kg',
            style: AppStyles.styleSemiBold16,
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CustomButton(text: 'Close')),
          ),
        ],
      ),
    );
  }
}
