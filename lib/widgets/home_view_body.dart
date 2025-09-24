import 'package:first_app/models/gender_model.dart';
import 'package:first_app/core/utils/app_styles.dart';
import 'package:first_app/views/calculation_view.dart';
import 'package:first_app/widgets/custom_button.dart';
import 'package:first_app/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Text(
            'Please choose your gender',
            style: AppStyles.styleMeduim24,
          ),
          const SizedBox(height: 30),
          GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "Male";
              });
            },
            child: CustomContainer(
              genderModel: GenderModel(
                gender: 'Male',
                genderColor: const Color(0xff519234),
                image: 'assets/images/male.png',
                backgroundColor: const Color(0xffF0F8EC),
              ),
              isChoosen: selectedGender == "Male",
            ),
          ),
          const SizedBox(height: 30),
          GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "Female";
              });
            },
            child: CustomContainer(
              genderModel: GenderModel(
                gender: 'Female',
                genderColor: const Color(0xffCE922A),
                image: 'assets/images/female.png',
                backgroundColor: const Color(0xffFBF6EE),
              ),
              isChoosen: selectedGender == "Female",
            ),
          ),
          const Expanded(child: SizedBox()),
          GestureDetector(
            onTap: () {
              if (selectedGender != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CalculationView(gender: selectedGender!),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select a gender")),
                );
              }
            },
            child: const CustomButton(text: 'Continue'),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
