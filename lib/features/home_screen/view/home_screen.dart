import 'package:flutter/material.dart';
import 'package:task_codeedex/constants/colors.dart';

class HomePage extends StatelessWidget {
  final String mobile;
  const HomePage({super.key, required this.mobile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldbg,
      appBar: AppBar(
        backgroundColor: AppColors.appBarbg,
        title: const Text("Home"),
      centerTitle: true,),
      body: Center(
        child: Text(
          "User Login Number \n$mobile",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}