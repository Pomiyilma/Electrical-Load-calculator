import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const ElectricalLoadApp());
}

class ElectricalLoadApp extends StatefulWidget {
  const ElectricalLoadApp({super.key});

  @override
  State<ElectricalLoadApp> createState() => _ElectricalLoadAppState();
}

class _ElectricalLoadAppState extends State<ElectricalLoadApp> {
  Locale _currentLocale = const Locale('en');

  void _toggleLanguage() {
    setState(() {
      _currentLocale = _currentLocale.languageCode == 'en'
          ? const Locale('am')
          : const Locale('en');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Electrical Load Calculator',
      debugShowCheckedModeBanner: false,

      locale: _currentLocale,                    // ← Dynamic locale

      supportedLocales: const [Locale('en'), Locale('am')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: CalculatorScreen(onLanguageToggle: _toggleLanguage),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'screens/calculator_screen.dart';
//
// void main() {
//   runApp(const ElectricalLoadApp());
// }
//
// class ElectricalLoadApp extends StatelessWidget {
//   const ElectricalLoadApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Electrical Load Calculator',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: .fromSeed(
//             seedColor: Colors.indigo,
//             brightness: Brightness.light
//         ),
//         useMaterial3: true,  //for modern material Design
//       ),
//       home: const CalculatorScreen(),
//     );
//   }
// }