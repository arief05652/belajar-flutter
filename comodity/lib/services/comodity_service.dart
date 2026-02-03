import 'package:dio/dio.dart';

import '../models/comodity_model.dart';

class ComodityService {
  final dio = Dio();

  Future<ComodityModel> getComodity(String url) async {
    final response = await dio.get('https://api.gold-api.com/price/$url');
    return ComodityModel.fromJson(response.data);
  }
}
