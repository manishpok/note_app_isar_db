import 'package:flutter/material.dart';
import 'package:note_application_isar_database/models/memo_database.dart';
import 'package:note_application_isar_database/pages/memo_page.dart';
import 'package:note_application_isar_database/pages/setting_page.dart';
import 'package:note_application_isar_database/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  //LETS GET THE ACCESS OF THE MEMO DATABASE
  WidgetsFlutterBinding.ensureInitialized();
  MemoDatabase.initialize();
  runApp(
    MultiProvider(
      providers: [
        //GET THE MEMO DATABASE PROVIDER
        ChangeNotifierProvider(create: (context) => MemoDatabase()),

        //GET  THE THEME PROVIDER
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MemoPage(),

      theme: Provider.of<ThemeProvider>(context).themeData,
      routes: {
        '/memo_page': (context) => MemoPage(),
        '/setting_page': (context) => SettingPage(),
      },
    );
  }
}
