part of 'main_bloc.dart';

sealed class MainEvent {}

class GetCurrencies extends MainEvent {}
class ChooseLanguage extends MainEvent {}
class ChooseDate extends MainEvent {}
class Calc extends MainEvent {
  final Currency currency;
  Calc(this.currency);
}
class ChangeDate extends MainEvent {
  final String date;
  ChangeDate(this.date);
}