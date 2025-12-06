import 'package:flutter/material.dart';
import 'package:state_management/data/models/province_response.dart';
import 'package:state_management/data/repositories/province_repository.dart';
import 'package:state_management/features/province/widgets/province_item.dart';
import 'package:state_management/features/province/widgets/province_loader.dart';

class ProvincePage extends StatefulWidget {
  const ProvincePage({super.key});

  @override
  State<ProvincePage> createState() => _ProvincePageState();
}

class _ProvincePageState extends State<ProvincePage> {
  bool _isLoading = false;

  final List<ProvinceResponse> _provinceList = [];

  Future<void> _getProvinces() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final provinceRepository = ProvinceRepository();
      final provinceList = await provinceRepository.getProvinces();

      if (provinceList.isNotEmpty) {
        _provinceList.clear();
        _provinceList.addAll(provinceList);
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getProvinces();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Indonesia Provinces')),
      body: _isLoading
          ? const ProvinceLoader()
          : _provinceList.isEmpty
          ? Center(
              child: Text(
                'No province found',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            )
          : ListView.separated(
              itemCount: _provinceList.length,
              separatorBuilder: (context, index) => const SizedBox(height: 1),
              itemBuilder: (context, index) {
                return ProvinceItem(province: _provinceList[index]);
              },
            ),
    );
  }
}
