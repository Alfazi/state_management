import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/data/models/province_response.dart';
import 'package:state_management/features/province/bloc/province_bloc.dart';
import 'package:state_management/features/province/bloc/province_event.dart';
import 'package:state_management/features/province/widgets/province_item.dart';

class ProvinceList extends StatelessWidget {
  final List<ProvinceResponse> provinces;

  const ProvinceList({super.key, required this.provinces});

  @override
  Widget build(BuildContext context) {
    if (provinces.isEmpty) {
      return Center(
        child: Text(
          'No province found',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return Column(
      children: [
        FilledButton(
          onPressed: () {
            context.read<ProvinceBloc>().add(LoadProvincesEvent());
          },
          child: Text('Refresh Data'),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: provinces.length,
            separatorBuilder: (context, index) => SizedBox(height: 16),
            itemBuilder: (context, index) =>
                ProvinceItem(province: provinces[index]),
          ),
        ),
      ],
    );
  }
}
