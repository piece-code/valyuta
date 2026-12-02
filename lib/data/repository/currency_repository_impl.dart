import 'package:valyuta/data/model/currency.dart';

import 'package:valyuta/util/result.dart';

import '../../domain/repository/currency_repository.dart';
import '../source/network/api/currency_api.dart';

class CurrencyRepositoryImpl implements CurrencyRepository {
  final CurrencyApi api = CurrencyApi.instance;

  static CurrencyRepositoryImpl? _instance;
  CurrencyRepositoryImpl._();
  static CurrencyRepository get instance => _instance ?? CurrencyRepositoryImpl._();

  @override
  Future<Result<List<Currency>>> getCurrencies() => runCatching(() async {
    return Success(await api.getCurrencies());
  });

  @override
  Future<Result<List<Currency>>> getCurrenciesByDate(String date) => runCatching(() async {
    return Success(await api.getCurrenciesByDate(date));
  });
}