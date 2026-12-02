import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:valyuta/presentation/screen/main/bloc/main_bloc.dart';
import 'package:valyuta/presentation/theme/colors.dart';
import 'package:valyuta/presentation/widget/currency_item.dart';

import '../../../data/model/app_language.dart';
import '../../../data/model/currency.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/language_controller.dart';
import '../../dialog/converter_dialog.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<MainBloc, MainState>(
    listener: (context, state) {
      if (state.showLanguageDialog) {
        showLanguageDialog(context);
      }
      if (state.showDateDialog) {
        pickDate(context);
      }
      if (state.showConverterDialog != null) {
        showConverterDialog(context, state.showConverterDialog!);
      }
    },
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Column(
        children: [
          Container(
            height: 64,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              // borderRadius: BorderRadius.only(
              //   bottomLeft: Radius.circular(16),
              //   bottomRight: Radius.circular(16),
              // ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.onBackgroundVariant,
                  spreadRadius: 5,
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                    AppLocalizations.of(context)!.currency,
                    style: TextStyle(
                        color: AppColors.background,
                        fontSize: 20,
                        fontWeight: FontWeight.w500
                    )
                ),
                Spacer(),
                BlocBuilder<MainBloc, MainState>(
                  builder: (context, state) {
                    return state.date.isNotEmpty ? TextButton(
                      onPressed: () {context.read<MainBloc>().add(ChooseDate());},
                      child: Text(
                        state.date,
                        style: TextStyle(
                          color: AppColors.onPrimary,
                          fontSize: 20
                        )
                      )
                    ) : Container();
                  },
                ),
                SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    context.read<MainBloc>().add(ChooseLanguage());
                  },
                  icon: Icon(Icons.language),
                  color: AppColors.background,
                )
              ],
            ),
          ),
          Expanded(child: BlocBuilder<MainBloc, MainState>(
            builder: (context, state) {
              if (state.isLoading) {
                return Center(child: CircularProgressIndicator(
                  color: AppColors.primary,
                ));
              }
              if (state.errorMessage != null) {
                return Center(
                    child: Text(
                      state.errorMessage!,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.error
                      ),
                    )
                );
              }
              return ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 16),
                shrinkWrap: true,
                itemCount: state.currencies.length,
                itemBuilder: (context, index) => CurrencyItem(
                    onTap: () {context.read<MainBloc>().add(Calc(state.currencies[index]));},
                    currency: state.currencies[index]
                ),
              );
            },
          ))
        ],
      )),
    ),
  );
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.onPrimary,
              surface: AppColors.background,
              onSurface: AppColors.onBackground,
            ),
            scaffoldBackgroundColor: AppColors.background,
            datePickerTheme: DatePickerThemeData(
              backgroundColor: AppColors.background,
              inputDecorationTheme: InputDecorationTheme(
                labelStyle: TextStyle(color: AppColors.primary),
                hintStyle: TextStyle(color: AppColors.onBackground.withAlpha(128)),
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
              ),
              dayStyle: TextStyle(
                color: AppColors.onBackground,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              )
            ),
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: AppColors.primary,
              selectionColor: AppColors.primary.withAlpha(80),
              selectionHandleColor: AppColors.primary,
            ),
            textTheme: TextTheme(
              bodyMedium: TextStyle(
                color: AppColors.onBackground,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              )
            )
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      context.read<MainBloc>().add(ChangeDate(DateFormat('yyyy-MM-dd').format(picked)));
    }
  }

  Future<void> showLanguageDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (dialogContext) {
        final controller = LanguageController.instance;

        return SimpleDialog(
          backgroundColor: AppColors.background,
          title: Text(AppLocalizations.of(context)!.selectLanguage),
          children: AppLanguage.values.map((language) {
            final isSelected = language == controller.currentLanguage;

            return ListTile(
              title: Text(language.title),
              trailing: isSelected
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () async {
                await controller.changeLanguage(language);
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              },
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> showConverterDialog(BuildContext context, Currency currency) {
    return showDialog(
      context: context,
      builder: (_) => ConverterDialog(currency: currency),
    );
  }
}
