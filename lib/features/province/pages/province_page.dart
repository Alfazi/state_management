import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management/features/province/providers/province_provider.dart';
import 'package:state_management/features/province/widgets/province_list.dart';
import 'package:state_management/features/province/widgets/province_loader.dart';

class ProvincePage extends ConsumerWidget {
  const ProvincePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provinceState = ref.watch(provinceProvider);

    ref.listen<ProvinceState>(provinceProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
        ref.read(provinceProvider.notifier).clearErrorMessage();
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text('Indonesia Province')),
      body: provinceState.isLoading
          ? Center(child: ProvinceLoader())
          : ProvinceList(),
    );
  }
}
