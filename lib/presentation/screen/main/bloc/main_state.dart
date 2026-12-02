part of 'main_bloc.dart';

class MainState {
  final bool isLoading;
  final String? errorMessage;
  final List<Currency> currencies;
  final String date;
  final bool showLanguageDialog;
  final bool showDateDialog;
  final Currency? showConverterDialog;

  MainState({
    this.isLoading = false,
    this.errorMessage,
    this.currencies = const [],
    this.date = '',
    this.showLanguageDialog = false,
    this.showDateDialog = false,
    this.showConverterDialog,
  });

  MainState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<Currency>? currencies,
    String? date,
    bool? showLanguageDialog,
    bool? showDateDialog,
    Currency? showConverterDialog,
  }) => MainState(
    isLoading: isLoading ?? false,
    errorMessage: errorMessage,
    currencies: currencies ?? this.currencies,
    date: date ?? this.date,
    showLanguageDialog: showLanguageDialog ?? false,
    showDateDialog: showDateDialog ?? false,
    showConverterDialog: showConverterDialog,
  );
}
