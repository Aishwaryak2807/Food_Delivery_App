// // import 'package:flutter/material.dart';
// // import 'package:flutter_localizations/flutter_localizations.dart';
// // import 'generated/l10n.dart';  // 👈 import the generated file
// // import 'package:fooddelivery/Common/constants.dart';
// // import 'package:fooddelivery/Common/theme.dart';
// // import 'package:fooddelivery/widgets/gesture_deductor.dart';
// // import 'Screen/login_screen.dart';


// // void main() {
// //   runApp(InitialScreen());
// // }

// // class InitialScreen extends StatelessWidget {
// //   const InitialScreen({super.key});

// //  @override
// //   Widget build(BuildContext context) {
// //     return HomeGestureDetector(
// //       onTap: () { 
// //         FocusManager.instance.primaryFocus!.unfocus();
// //        },
// //       child: MaterialApp(
// //         home: loginScreen(),
// //         title:  appName,
// //         debugShowCheckedModeBanner: false,
       
// //         theme: AppTheme.lightTheme(context),
// //         darkTheme: AppTheme.darkTheme(context),
// //         themeMode: ThemeMode.system,
      
// //       ),
// //     );
    
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'generated/l10n.dart';  // 👈 generated intl_utils file
// import 'package:fooddelivery/Common/constants.dart';
// import 'package:fooddelivery/Common/theme.dart';
// import 'package:fooddelivery/widgets/gesture_deductor.dart';
// import 'Screen/login_screen.dart';



// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   // Helper to change locale from anywhere
//   static void setLocale(BuildContext context, Locale newLocale) {
//     final _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
//     state?.setLocale(newLocale);
//   }

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   Locale _locale = const Locale('en'); // default English

//   void setLocale(Locale newLocale) {
//     setState(() {
//       _locale = newLocale;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return HomeGestureDetector(
//       onTap: () {
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: appName,
//         theme: AppTheme.lightTheme(context),
//         darkTheme: AppTheme.darkTheme(context),
//         themeMode: ThemeMode.system,

//         // ✅ Localization setup
//         locale: _locale,
//         supportedLocales: S.delegate.supportedLocales,
//         localizationsDelegates: const [
//           S.delegate,
//           GlobalMaterialLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//           GlobalCupertinoLocalizations.delegate,
//         ],

//         // Initial page
//         home: const loginScreen(),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Use the generated l10n.dart file (not messages_all.dart)
import 'generated/l10n.dart';

import 'Screen/login_screen.dart';
import 'package:fooddelivery/Common/constants.dart';
import 'package:fooddelivery/Common/theme.dart';
import 'package:fooddelivery/widgets/gesture_deductor.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // Helper to change locale dynamically
  static void setLocale(BuildContext context, Locale newLocale) {
    final _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale; //= const Locale('en');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return HomeGestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: appName,
        theme: AppTheme.lightTheme(context),
        darkTheme: AppTheme.darkTheme(context),
        themeMode: ThemeMode.system,

        // Localization config
        locale: _locale,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        home: const loginScreen(),
      ),
    );
  }
}
