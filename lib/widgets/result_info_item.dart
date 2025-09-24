import 'package:first_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class ResultInfoItem extends StatelessWidget {
  const ResultInfoItem({
    super.key, required this.item, required this.text,
  });
  final String item;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          item,
          style: AppStyles.styleSemiBold20,
        ),
        Text(text),
      ],
    );
  }
}
