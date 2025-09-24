import 'package:first_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:simple_ruler_picker/simple_ruler_picker.dart';

class UserHeight extends StatefulWidget {
  const UserHeight({super.key, required this.onChanged});
  final Function(double value) onChanged;

  @override
  State<UserHeight> createState() => _UserHeightState();
}

class _UserHeightState extends State<UserHeight> {
  int height = 170;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 370,
      padding: const EdgeInsets.all(25),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: const Color(0xFFFBF6EE),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 6,
            offset: Offset(0, 2),
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 15,
        children: [
          Text(
            'Height (cm)',
            textAlign: TextAlign.center,
            style: AppStyles.styleMeduim16,
          ),
          Text(
            height.toString(),
            textAlign: TextAlign.center,
            style: AppStyles.styleBold48,
          ),
          Container(
            width: 320,
            padding: const EdgeInsets.all(5),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(),
            child: SimpleRulerPicker(
              minValue: 0,
              maxValue: 230,
              initialValue: height,
              onValueChanged: (value) {
                print("Selected value: $value");
                height = value;
                widget.onChanged(value.toDouble());
                setState(() {});
              },
              scaleLabelSize: 16,
              scaleBottomPadding: 8,
              scaleItemWidth: 12,
              longLineHeight: 30,
              shortLineHeight: 15,
              lineColor: Color(0xffC4C4C4),
              selectedColor: Color(0xffCE922A),
              labelColor: Color(0xffCE922A),
              lineStroke: 3,
              height: 100,
            ),
          ),
        ],
      ),
    );
  }
}
