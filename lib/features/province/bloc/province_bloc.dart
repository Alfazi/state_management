import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management/data/repositories/province_repository.dart';
import 'package:state_management/features/province/bloc/province_event.dart';
import 'package:state_management/features/province/bloc/province_state.dart';

class ProvinceBloc extends Bloc<ProvinceEvent, ProvinceState> {
  final ProvinceRepository provinceRepository;

  ProvinceBloc(this.provinceRepository) : super(ProvinceInitial()) {
    on<LoadProvincesEvent>((event, emit) async {
      emit(ProvinceLoading());

      try {
        final provinces = await provinceRepository.getProvinces();
        emit(ProvinceLoaded(provinces));
      } catch (e) {
        emit(ProvinceError(e.toString()));
      }
    });
  }
}
