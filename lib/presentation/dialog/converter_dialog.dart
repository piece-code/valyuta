import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:valyuta/data/model/currency.dart';
import 'package:valyuta/presentation/theme/colors.dart';

import '../../data/model/app_language.dart';
import '../../l10n/app_localizations.dart';
import '../../util/language_controller.dart';

Future<void> showConverterDialog(BuildContext context, Currency currency) {
  return showDialog(
    context: context,
    builder: (_) => ConverterDialog(currency: currency),
  );
}

class ConverterDialog extends StatefulWidget {
  final Currency currency;

  const ConverterDialog({super.key, required this.currency});

  @override
  State<ConverterDialog> createState() => _ConverterDialogState();
}

class _ConverterDialogState extends State<ConverterDialog> {
  final _controller = TextEditingController(text: '1');
  final language =
      LanguageController.instance.currentLanguage;

  bool _currencyToUzs = true;
  double _result = 0;

  double get _unitRate {
    final rate = double.tryParse(
      widget.currency.rate.replaceAll(' ', '').replaceAll(',', '.'),
    ) ??
        0;
    final nominal = double.tryParse(widget.currency.nominal) ?? 1;
    return nominal == 0 ? rate : rate / nominal;
  }

  String get _currencyName => switch (language) {
    AppLanguage.english => widget.currency.ccyNmEN,
    AppLanguage.uzbek => widget.currency.ccyNmUZ,
    AppLanguage.uzbekCyrillic => widget.currency.ccyNmUZC,
    AppLanguage.russian => widget.currency.ccyNmRU,
  };

  void _calculate() {
    final input =
        double.tryParse(_controller.text.replaceAll(',', '.')) ?? 0;

    setState(() {
      if (_currencyToUzs) {
        _result = input * _unitRate;
      } else {
        _result = _unitRate == 0 ? 0 : input / _unitRate;
      }
    });
  }

  void _swap() {
    setState(() => _currencyToUzs = !_currencyToUzs);
    _calculate();
  }

  @override
  void initState() {
    _calculate();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final from = _currencyToUzs ? widget.currency.ccy : 'UZS';
    final to = _currencyToUzs ? 'UZS' : widget.currency.ccy;
    final formatter = NumberFormat('#,##0.00', 'en_US');

    return Dialog(
      backgroundColor: AppColors.background,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_currencyName, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.currency.nominal} ${widget.currency.ccy} = ${widget.currency.rate} UZS',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.onBackground,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _controller,
                    autofocus: true,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onBackground,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    decoration: InputDecoration(
                        labelText: from,
                        labelStyle: TextStyle(
                          color: AppColors.primary,
                        ),
                        border: const OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        )
                    ),
                    onChanged: (_) => _calculate(),
                  ),
                  Center(
                    child: IconButton(
                      icon: const Icon(Icons.swap_vert),
                      tooltip: '$from ⇄ $to',
                      onPressed: _swap,
                      color: AppColors.primary,
                    ),
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: to,
                      border: const OutlineInputBorder(),
                    ),
                    child: Text(
                      formatter.format(_result),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onBackground,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    AppLocalizations.of(context)!.close,
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}