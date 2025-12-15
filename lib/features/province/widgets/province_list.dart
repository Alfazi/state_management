import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management/data/models/province_response.dart';
import 'package:state_management/features/province/controllers/province_controller.dart';
import 'package:state_management/features/province/widgets/province_item.dart';

class ProvinceList extends StatelessWidget {
  final RxList<ProvinceResponse> provinces;

  const ProvinceList({super.key, required this.provinces});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProvinceController>();

    return Column(
      children: [
        FilledButton(
          onPressed: controller.getProvinces,
          child: Text('Refresh Data'),
        ),
        Expanded(
          child: Obx(
            () => ListView.separated(
              padding: EdgeInsets.all(16),
              itemCount: provinces.length,
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemBuilder: (context, index) =>
                  ProvinceItem(province: provinces[index]),
            ),
          ),
        ),
      ],
    );
  }
}
