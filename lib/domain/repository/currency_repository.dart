import 'package:valyuta/data/model/currency.dart';
import 'package:valyuta/util/result.dart';

abstract interface class CurrencyRepository {
  Future<Result<List<Currency>>> getCurrencies();
  Future<Result<List<Currency>>> getCurrenciesByDate(String date);
}