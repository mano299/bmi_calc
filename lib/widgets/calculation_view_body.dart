import 'package:first_app/core/utils/app_styles.dart';
import 'package:first_app/models/user_info_model.dart';
import 'package:first_app/widgets/custom_button.dart';
import 'package:first_app/widgets/custom_dialog.dart';
import 'package:first_app/widgets/user_height.dart';
import 'package:first_app/widgets/user_info_container.dart';
import 'package:flutter/material.dart';

class CalculationViewBody extends StatefulWidget {
  const CalculationViewBody({super.key, required this.gender});
  final String gender;
  @override
  State<CalculationViewBody> createState() => _CalculationViewBodyState();
}

class _CalculationViewBodyState extends State<CalculationViewBody> {
  int age = 26;
  int weight = 65;
  double height = 170; 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Please Modify the values',
            style: AppStyles.styleMeduim24,
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: UserInfoContainer(
                  isWeight: true,
                  userInfoModel:
                      UserInfoModel(measure: 'Weight (kg)', number: weight),
                  onChanged: (val) {
                    setState(() {
                      weight = val;
                    });
                  },
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: UserInfoContainer(
                  isWeight: false,
                  userInfoModel: UserInfoModel(measure: 'Age', number: age),
                  onChanged: (val) {
                    setState(() {
                      age = val;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          UserHeight(
            onChanged: (value) {
              height = value;
            },
          ),
          const SizedBox(height: 50),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(36),
                  ),
                  child: SizedBox(
                    width: 900,
                    height: 442,
                    child: CustomDialog(
                      age: age,
                      height: height,
                      weight: weight,
                      gender: widget.gender,
                    ),
                  ),
                ),
              );
            },
            child: const CustomButton(text: 'Calculate'),
          ),
        ],
      ),
    );
  }
}
