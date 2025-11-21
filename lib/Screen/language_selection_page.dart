// import 'package:flutter/material.dart';
// import 'package:fooddelivery/generated/l10n.dart';
// import '../main.dart'; // for MyApp.setLocale

// class LanguageSelectionPage extends StatefulWidget {
//   const LanguageSelectionPage({super.key});

//   @override
//   State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
// }

// class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
//   late String _selectedLanguage;

//   @override
//   void initState() {
//     super.initState();
//     _selectedLanguage = Localizations.localeOf(context).languageCode;
//   }

//   @override
//   Widget build(BuildContext context) {
//     Locale currentLocale = Localizations.localeOf(context);

//     // Map of language codes to display names
//     final Map<String, String> languages = {
//       'en': 'English',
//       'hi': 'हिन्दी',
//     };

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(S.of(context).selectLanguage),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // Instruction text
//             Text(
//               S.of(context).chooseLanguageMessage,
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 20),

//             // Demo content
//             Card(
//               elevation: 3,
//               margin: const EdgeInsets.only(bottom: 20),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       S.of(context).demoTitle,
//                       style: Theme.of(context)
//                           .textTheme
//                           .titleLarge
//                           ?.copyWith(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       S.of(context).demoParagraph,
//                       style: Theme.of(context).textTheme.bodyMedium,
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // Dropdown for language selection
//             DropdownButton<String>(
//               value: _selectedLanguage,
//               onChanged: (String? newValue) {
//                 if (newValue != null) {
//                   setState(() {
//                     _selectedLanguage = newValue;
//                   });
//                   MyApp.setLocale(context, Locale(newValue));
//                 }
//               },
//               items: languages.entries
//                   .map((entry) => DropdownMenuItem<String>(
//                         value: entry.key,
//                         child: Text(entry.value),
//                       ))
//                   .toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:fooddelivery/generated/l10n.dart';
import '../main.dart';



class LanguageSelectionPage extends StatefulWidget {
  const LanguageSelectionPage({super.key});

  @override
  State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  late String _selectedLanguage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Safe to access Localizations here
    _selectedLanguage = Localizations.localeOf(context).languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, String> languages = {
      'en': 'English',
      'fr': 'Français',
      'ja': '日本語',
      'es': 'Español',
      'de': 'Deutsch',
      'hi': 'हिन्दी',
      'ta':'Tamil',
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).selectLanguage,
        style:TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              S.of(context).chooseLanguageMessage,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).demoTitle,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      S.of(context).demoParagraph,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            DropdownButton<String>(
              value: _selectedLanguage,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedLanguage = newValue;
                  });
                  MyApp.setLocale(context, Locale(newValue));
                }
              },
              items: languages.entries
                  .map((entry) => DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(entry.value),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
