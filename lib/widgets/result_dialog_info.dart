import 'package:first_app/models/result_dialog_info_model.dart';
import 'package:first_app/widgets/result_info_item.dart';
import 'package:flutter/material.dart';

class ResultDialogInfo extends StatelessWidget {
  const ResultDialogInfo({super.key, required this.resultDialogInfoModel});
  final ResultDialogInfoModel resultDialogInfoModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ResultInfoItem(
          item: "${resultDialogInfoModel.weight} kg",
          text: 'Weight',
        ),
        ResultInfoItem(
          item: "${resultDialogInfoModel.height.toInt()} cm",
          text: 'Height',
        ),
        ResultInfoItem(
          item: "${resultDialogInfoModel.age}",
          text: 'Age',
        ),
        ResultInfoItem(
          item: resultDialogInfoModel.gender,
          text: 'Gender',
        ),
      ],
    );
  }
}
