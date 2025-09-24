import 'package:first_app/core/utils/app_styles.dart';
import 'package:first_app/models/user_info_model.dart';
import 'package:flutter/material.dart';

import 'custom_icon.dart';

class UserInfoContainer extends StatefulWidget {
  const UserInfoContainer({
    super.key,
    required this.userInfoModel,
    required this.isWeight,
    required this.onChanged,
  });

  final UserInfoModel userInfoModel;
  final bool isWeight;
  final Function(int value) onChanged;

  @override
  State<UserInfoContainer> createState() => _UserInfoContainerState();
}

class _UserInfoContainerState extends State<UserInfoContainer> {
  int weight = 65;
  int age = 26;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: const Color(0xffFBF6EE),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 6,
            offset: Offset(0, 2),
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            widget.userInfoModel.measure,
            style: AppStyles.styleMeduim16,
          ),
          const SizedBox(height: 13.5),
          Text(
            widget.isWeight ? weight.toString() : age.toString(),
            style: AppStyles.styleBold48,
          ),
          const SizedBox(height: 15.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomIcon(
                icon: Icons.remove_outlined,
                onTap: () {
                  if (widget.isWeight) {
                    weight--;
                    widget.onChanged(weight);
                    setState(() {});
                  } else {
                    age--;
                    widget.onChanged(age);
                    setState(() {});
                  }
                },
              ),
              const SizedBox(width: 30),
              CustomIcon(
                icon: Icons.add_outlined,
                onTap: () {
                  if (widget.isWeight) {
                    weight++;
                    widget.onChanged(weight);
                    setState(() {});
                  } else {
                    age++;
                    widget.onChanged(age);
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
