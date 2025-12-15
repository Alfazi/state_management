import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/features/province/controllers/province_controller.dart';
import 'package:state_management/features/province/widgets/province_list.dart';
import 'package:state_management/features/province/widgets/province_loader.dart';

class ProvincePage extends StatelessWidget {
  const ProvincePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProvinceController(Get.find()));

    return Scaffold(
      appBar: AppBar(title: Text('Indonesia Province')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: ProvinceLoader());
        } else if (controller.provinces.isEmpty) {
          return Center(
            child: Text(
              'No province found',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        } else {
          return ProvinceList(provinces: controller.provinces);
        }
      }),
    );
  }
}
