class Currency {
  final int id;
  final String code;
  final String ccy;
  final String ccyNmRU;
  final String ccyNmUZ;
  final String ccyNmUZC;
  final String ccyNmEN;
  final String nominal;
  final String rate;
  final String diff;
  final String date;

  Currency({
    required this.id,
    required this.code,
    required this.ccy,
    required this.ccyNmRU,
    required this.ccyNmUZ,
    required this.ccyNmUZC,
    required this.ccyNmEN,
    required this.nominal,
    required this.rate,
    required this.diff,
    required this.date,
  });

  Currency.fromJson(Map<String, dynamic> json):
    id = json['id'],
    code = json['Code'],
    ccy = json['Ccy'],
    ccyNmRU = json['CcyNm_RU'],
    ccyNmUZ = json['CcyNm_UZ'],
    ccyNmUZC = json['CcyNm_UZC'],
    ccyNmEN = json['CcyNm_EN'],
    nominal = json['Nominal'],
    rate = json['Rate'],
    diff = json['Diff'],
    date = json['Date'];

  Map<String, dynamic> toJson() => {
    'id': id,
    'Code': code,
    'Ccy': ccy,
    'CcyNm_RU': ccyNmRU,
    'CcyNm_UZ': ccyNmUZ,
    'CcyNm_UZC': ccyNmUZC,
    'CcyNm_EN': ccyNmEN,
    'Nominal': nominal,
    'Rate': rate,
    'Diff': diff,
    'Date': date,
  };
}