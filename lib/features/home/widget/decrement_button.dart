import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/features/home/bloc/home_bloc.dart';
import 'package:state_management/features/home/bloc/home_event.dart';

class DecrementButton extends StatelessWidget {
  const DecrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: () => context.read<HomeBloc>().add(DecrementEvent()),
      child: Text('Decrement'),
    );
  }
}
