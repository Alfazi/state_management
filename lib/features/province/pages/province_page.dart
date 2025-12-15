import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/features/province/bloc/province_bloc.dart';
import 'package:state_management/features/province/bloc/province_event.dart';
import 'package:state_management/features/province/bloc/province_state.dart';
import 'package:state_management/features/province/widgets/province_list.dart';
import 'package:state_management/features/province/widgets/province_loader.dart';

class ProvincePage extends StatefulWidget {
  const ProvincePage({super.key});

  @override
  State<ProvincePage> createState() => _ProvincePageState();
}

class _ProvincePageState extends State<ProvincePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProvinceBloc>().add(LoadProvincesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Indonesia Province')),
      body: BlocConsumer<ProvinceBloc, ProvinceState>(
        listener: (context, state) {
          if (state is ProvinceError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ProvinceLoading) {
            return Center(child: ProvinceLoader());
          } else if (state is ProvinceLoaded) {
            return ProvinceList(provinces: state.provinces);
          } else if (state is ProvinceError) {
            return Center(
              child: Text(
                'No province found',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            );
          }
          return Center(child: ProvinceLoader());
        },
      ),
    );
  }
}
