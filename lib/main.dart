import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_with_provider/Provider/theme_changer.dart';

import 'home_page.dart';

void main() {
  runApp( MultiProvider(providers: [
    ChangeNotifierProvider(create:  (context) => ThemeChangerProvider(),)
  ],child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeChangerProvider(),
      child: Consumer<ThemeChangerProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.theme,
            home: HomePage(),
          );
        },
      ),
    );
  }
}

