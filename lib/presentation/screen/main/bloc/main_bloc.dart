import 'package:bloc/bloc.dart';
import 'package:valyuta/data/repository/currency_repository_impl.dart';
import 'package:valyuta/domain/repository/currency_repository.dart';

import '../../../../data/model/currency.dart';
import '../../../../util/result.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {

  MainBloc() : super(MainState()) {
    final CurrencyRepository currencyRepository = CurrencyRepositoryImpl.instance;

    on<GetCurrencies>((event, emit) async {
      emit(state.copyWith(isLoading: true));
      final result = await currencyRepository.getCurrencies();
      switch(result) {
        case Success(data: List<Currency> currencies):
          emit(state.copyWith(
            currencies: currencies,
            date: currencies.isNotEmpty ? currencies[0].date : '',
          ));
          break;
        case Error(message: final errorMessage):
          emit(state.copyWith(errorMessage: errorMessage,));
          break;
      }
    });

    on<ChooseLanguage>((event, emit) {
      emit(state.copyWith(showLanguageDialog: true));
    });

    on<ChooseDate>((event, emit) {
      emit(state.copyWith(showDateDialog: true));
    });

    on<Calc>((event, emit) {
      emit(state.copyWith(showConverterDialog: event.currency));
    });

    on<ChangeDate>((event, emit) async {
      emit(state.copyWith(isLoading: true, date: ''));
      final result = await currencyRepository.getCurrenciesByDate(event.date);
      switch(result) {
        case Success(data: List<Currency> currencies):
          emit(state.copyWith(
            currencies: currencies,
            date: currencies.isNotEmpty ? currencies[0].date : '',
          ));
          break;
        case Error(message: final errorMessage):
          emit(state.copyWith(errorMessage: errorMessage,));
          break;
      }
    });
  }
}
