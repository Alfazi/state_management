import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/features/home/controllers/home_controller.dart';

class IncrementButton extends StatelessWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return FilledButton(
      onPressed: controller.increment,
      child: Text('Increment'),
    );
  }
}
