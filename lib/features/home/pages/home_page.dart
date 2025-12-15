import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/features/home/bloc/home_bloc.dart';
import 'package:state_management/features/home/bloc/home_state.dart';
import 'package:state_management/features/home/widget/decrement_button.dart';
import 'package:state_management/features/home/widget/increment_button.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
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
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return Text(
                  '${state.counter}',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),
            DecrementButton(),
            IncrementButton(),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/province');
              },
              child: Text('Go To Province'),
            ),
          ],
        ),
      ),
    );
  }
}
