import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/features/home/controllers/home_controller.dart';
import 'package:state_management/features/home/widget/decrement_button.dart';
import 'package:state_management/features/home/widget/increment_button.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Obx(
              () => Text(
                '${controller.counter.value}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            DecrementButton(),
            IncrementButton(),
            ElevatedButton(
              onPressed: () {
                Get.toNamed('/province');
              },
              child: Text('Go To Province'),
            ),
          ],
        ),
      ),
    );
  }
}
