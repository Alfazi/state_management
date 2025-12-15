import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/features/home/controllers/home_controller.dart';

class DecrementButton extends StatelessWidget {
  const DecrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return FilledButton.tonal(
      onPressed: controller.decrement,
      child: Text('Decrement'),
    );
  }
}
