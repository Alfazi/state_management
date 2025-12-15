import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_management/data/models/province_response.dart';
import 'package:state_management/data/repositories/province_repository.dart';

// Provider for ProvinceRepository
final provinceRepositoryProvider = Provider<ProvinceRepository>((ref) {
  return ProvinceRepository();
});

// State class for province
class ProvinceState {
  final List<ProvinceResponse> provinceList;
  final bool isLoading;
  final String? errorMessage;

  ProvinceState({
    this.provinceList = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  ProvinceState copyWith({
    List<ProvinceResponse>? provinceList,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProvinceState(
      provinceList: provinceList ?? this.provinceList,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

// Notifier for managing province state
class ProvinceNotifier extends Notifier<ProvinceState> {
  @override
  ProvinceState build() {
    getProvinces();
    return ProvinceState();
  }

  Future<void> getProvinces() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repository = ref.read(provinceRepositoryProvider);
      final provinceList = await repository.getProvinces();
      state = state.copyWith(provinceList: provinceList, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void clearErrorMessage() {
    state = state.copyWith(errorMessage: null);
  }
}

// Provider for ProvinceNotifier
final provinceProvider = NotifierProvider<ProvinceNotifier, ProvinceState>(
  ProvinceNotifier.new,
);
