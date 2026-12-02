# Valyuta — O'zbekiston Markaziy Banki Valyuta Kurslari va Konvertor Dasturi

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%2300B4AB.svg?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC-blue?style=for-the-badge)

**Valyuta** — O'zbekiston Respublikasi Markaziy Banki (CBU) tomonidan taqdim etiladigan rasmiy valyuta kurslarini real vaqt rejimida hamda tarixiy sanalar bo'yicha ko'rish va o'zaro konvertatsiya qilish uchun mo'ljallangan zamonaviy Flutter mobil ilovasi.

---

## 📸 Xususiyatlari (Features)

- 💱 **Dolzarb valyuta kurslari**: O'zbekiston Markaziy Bankining eng so'nggi valyuta kurslari ro'yxatini ko'rish.
- 📅 **Sana bo'yicha arxiv (Historical Rates)**: Istalgan o'tgan sana uchun valyuta kurslarini qidirish va ko'rish.
- 🧮 **Valyuta konvertori (Calculator)**: Har bir valyuta uchun 2 tomonlama (masalan: `USD ⇄ UZS`) tezkor va aniq hisoblagich.
- 🌐 **Ko'p tillilik (Multi-language)**: 4 ta tilda to'liq qo'llab-quvvatlash:
  - 🇺🇿 O'zbekcha (Lotin)
  - 🇺🇿 Ўзбеkча (Kirill)
  - 🇬🇧 English
  - 🇷🇺 Русский
- 💾 **Sozlamalarni saqlash**: Tanlangan til qurilmaning mahalliy xotirasida (`SharedPreferences`) saqlanadi.
- 🎨 **Chiroyli UI / UX**: Foydalanish uchun qulay, zamonaviy dizayn va toza interfeys.

---

## 🛠 Texnologik stak (Tech Stack)

| Texnologiya / Kutubxona | Vazifasi |
| :--- | :--- |
| **Flutter / Dart** | Kross-platforma mobil dasturlash |
| **`flutter_bloc`** | BLoC (Business Logic Component) arxitekturasi va holatni boshqarish |
| **`dio`** | HTTP so'rovlarini yuborish va API bilan ishlash |
| **`talker_dio_logger`** | Network so mezonlari va loglarni kuzatish |
| **`shared_preferences`** | Lokal sozlamalarni saqlash (masalan, tanlangan til) |
| **`intl` & `flutter_localizations`** | Xalqaro tillar va sonlarni formatlash |

---

## 🏗 Arxitektura (Architecture)

Loyiha **Clean Architecture** tamoyillari va **BLoC** pattern'iga asoslanib qatlamlarga bo'lingan:

```text
lib/
├── data/
│   ├── model/           # Ma'lumotlar modellari (Currency, AppLanguage)
│   ├── repository/      # Repository implementatsiyasi (CurrencyRepositoryImpl)
│   └── source/          # API so'rovlari va lokal saqlash (CurrencyApi, AppPref)
├── domain/
│   └── repository/      # Repository interfeyslari (CurrencyRepository)
├── l10n/                # Localization fayllari (uz, uz_Cyrl, ru, en)
├── presentation/
│   ├── dialog/          # Kalkulyator va boshqa dialoglar (ConverterDialog)
│   ├── screen/          # Asosiy ekranlar va ularning BLoC qatlamlari
│   │   └── main/        # MainScreen, MainBloc, MainEvent, MainState
│   ├── theme/           # Ilova ranglari va uslublari
│   └── widget/          # Qayta ishlatiluvchi vidjetlar (CurrencyItem)
├── util/                # Yordamchi sinflar (LanguageController, Result pattern)
└── main.dart            # Ilovaga kirish nuqtasi
```

---

## 🚀 Ishga tushirish (Getting Started)

### Tizim talablari
- Flutter SDK (`>= 3.13.7`)
- Dart SDK
- Android Studio / VS Code

### Bosqichma-bosqich ko'rsatma

1. **Repozitoriyani klon qiling**:
   ```bash
   git clone https://github.com/piece-code/valyuta.git
   cd valyuta
   ```

2. **Kutubxonalarni yuklab oling**:
   ```bash
   flutter pub get
   ```

3. **Lokalizatsiya va koding loyihani shakllantirish**:
   ```bash
   flutter gen-l10n
   ```

4. **Ilovani ishga tushiring**:
   ```bash
   flutter run
   ```

---

## 🌐 API Manbasi

Ushbu ilova **O'zbekiston Respublikasi Markaziy Bankining** ochiq API xizmatidan foydalanadi:
- **Joriy kurslar**: `https://cbu.uz/uz/arkhiv-kursov-valyut/json/`
- **Sana bo'yicha kurslar**: `https://cbu.uz/uz/arkhiv-kursov-valyut/json/all/{YYYY-MM-DD}/`
