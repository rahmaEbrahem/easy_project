import 'package:easy_localization/easy_localization.dart';
import 'package:easy_project/easy_project.dart';
import 'package:flutter/cupertino.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path:
          'assets/translation', // <-- change the path of the translation files
      fallbackLocale: Locale('en'),
      child: EasyProject(),
    ),
  );
}
