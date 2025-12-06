import 'package:dio/dio.dart';
import 'package:state_management/data/models/province_response.dart';

class ProvinceRepository {
  final _dio = Dio(BaseOptions(baseUrl: 'https://open-api.my.id/api/wilayah'));

  Future<List<ProvinceResponse>> getProvinces() async {
    try {
      final response = await _dio.get('/provinces');

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData is List) {
          final dataList = responseData.map((item) {
            if (item is Map<String, dynamic>) {
              return ProvinceResponse.fromJson(item);
            }

            return null;
          }).toList();

          final provinceList = dataList.whereType<ProvinceResponse>().toList();

          if (provinceList.isEmpty) {
            throw Exception('Failed: Province is Empty');
          }

          return provinceList;
        } else {
          throw Exception('Failed: Response data is not a List');
        }
      } else {
        throw Exception('Failed: Status code ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed: $e');
    }
  }
}
