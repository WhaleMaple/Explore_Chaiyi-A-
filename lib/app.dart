import 'package:flutter/material.dart';
import 'pages/main_page.dart';

class ExploreChiayiApp extends StatelessWidget {
  const ExploreChiayiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '探索嘉義之旅',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}
