import 'package:state_management/data/models/province_response.dart';

abstract class ProvinceState {}

class ProvinceInitial extends ProvinceState {}

class ProvinceLoading extends ProvinceState {}

class ProvinceLoaded extends ProvinceState {
  final List<ProvinceResponse> provinces;

  ProvinceLoaded(this.provinces);
}

class ProvinceError extends ProvinceState {
  final String message;

  ProvinceError(this.message);
}
