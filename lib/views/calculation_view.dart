import 'package:first_app/core/utils/build_app_bar.dart';
import 'package:first_app/widgets/calculation_view_body.dart';
import 'package:flutter/material.dart';

class CalculationView extends StatelessWidget {
  const CalculationView({super.key, required this.gender});
  final String gender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(isHome: false, context: context),
      body: CalculationViewBody(gender: gender),
    );
  }
}
