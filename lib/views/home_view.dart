import 'package:first_app/core/utils/build_app_bar.dart';
import 'package:first_app/widgets/home_view_body.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(isHome: true, context: context),
      body: HomeViewBody(),
    );
  }

}
