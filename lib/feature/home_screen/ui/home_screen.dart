import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                if (context.locale.languageCode == 'en') {
                  context.setLocale(Locale('ar'));
                } else {
                  context.setLocale(Locale('en'));
                }
              },
              icon: Icon(Icons.translate),
            ),
            SizedBox(width: 15),
            Text(
              "title".tr(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight(700)),
            ),
          ],
        ),
      ),
    );
  }
}
