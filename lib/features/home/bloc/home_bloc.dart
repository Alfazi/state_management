import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/features/home/bloc/home_event.dart';
import 'package:state_management/features/home/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeState()) {
    on<IncrementEvent>((event, emit) {
      emit(state.copyWith(counter: state.counter + 1));
    });

    on<DecrementEvent>((event, emit) {
      emit(state.copyWith(counter: state.counter - 1));
    });
  }
}
