import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valyuta/presentation/screen/main/bloc/main_bloc.dart';
import 'package:valyuta/presentation/screen/main/main_screen.dart';
import 'package:valyuta/util/language_controller.dart';

import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  LanguageController.init(prefs);
  await LanguageController.instance.loadLanguage();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainBloc()..add(GetCurrencies()),
      child: ListenableBuilder(
        listenable: LanguageController.instance,
        builder: (context, _) => MaterialApp(
          locale: LanguageController.instance.currentLanguage.locale,

          supportedLocales: AppLocalizations.supportedLocales,

          localizationsDelegates: AppLocalizations.localizationsDelegates,

          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData( ),
          home: BlocProvider(
            create: (context) => MainBloc()..add(GetCurrencies()),
            child: MainScreen(),
          ),
        ),
      ),
    );
  }
}
