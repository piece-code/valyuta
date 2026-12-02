import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:valyuta/data/model/currency.dart';

import '../../data/model/app_language.dart';
import '../../util/language_controller.dart';
import '../theme/colors.dart';

class CurrencyItem extends StatelessWidget {
  const CurrencyItem({super.key, required this.onTap, required this.currency});
  final Function onTap;
  final Currency currency;

  @override
  Widget build(BuildContext context) {
    final language =
        LanguageController.instance.currentLanguage;

    final name = switch (language) {
      AppLanguage.english => currency.ccyNmEN,
      AppLanguage.uzbek => currency.ccyNmUZ,
      AppLanguage.uzbekCyrillic => currency.ccyNmUZC,
      AppLanguage.russian => currency.ccyNmRU,
    };

    final rate = double.tryParse(currency.rate) ?? 0;
    final diff = double.tryParse(currency.diff) ?? 0;

    final isPositive = diff >= 0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: InkWell(
          onTap: (){onTap();},
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.onBackgroundVariant,
                  spreadRadius: 0,
                  blurRadius: 5,
                  offset: const Offset(0, 0),
                ),
              ],
              border: Border.all(
                color: AppColors.onBackgroundVariant,
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          getFlagUrl(ccy: currency.ccy),
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  '${NumberFormat('#,##0.00', 'en_US').format(rate)} UZS',
                                  style: TextStyle(
                                    color: AppColors.onBackground,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  isPositive
                                      ? Icons.trending_up
                                      : Icons.trending_down,
                                  size: 18,
                                  color: isPositive
                                      ? Colors.green
                                      : Colors.red,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${diff.abs().toStringAsFixed(2)} UZS',
                                  style: TextStyle(
                                    color: isPositive
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }

  String getFlagUrl({
    required String ccy,
    int size = 160
  }) {
    final code = switch(ccy.toUpperCase()){
      'EUR' => 'eu',
      'XDR' => 'un',
      _ => ccy.substring(0, 2).toLowerCase()
    };
    return 'https://flagcdn.com/w$size/$code.png';
  }
}
