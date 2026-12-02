import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

import '../../../model/currency.dart';

class CurrencyApi {
  CurrencyApi._();
  static CurrencyApi? _instance;
  static CurrencyApi get instance => _instance ?? CurrencyApi._();

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://cbu.uz',
      receiveDataWhenStatusError: true,
      receiveTimeout: Duration(seconds: 30),
      sendTimeout: Duration(seconds: 30),
      connectTimeout: Duration(seconds: 30),
    ),
  )..interceptors.add(
    TalkerDioLogger(
      settings: const TalkerDioLoggerSettings(),
    ),
  );

  Future<List<Currency>> getCurrencies() async {
    final response = await dio.get('/uz/arkhiv-kursov-valyut/json/');
    return (response.data as List)
        .map((e) => Currency.fromJson(e))
        .toList();
  }
  Future<List<Currency>> getCurrenciesByDate(String date) async {
    final response = await dio.get('/uz/arkhiv-kursov-valyut/json/all/$date/');
    return (response.data as List)
        .map((e) => Currency.fromJson(e))
        .toList();
  }
}