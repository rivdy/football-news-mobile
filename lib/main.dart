import 'package:flutter/material.dart';
import 'package:football_news/menu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football News',
      theme: ThemeData(
        // Sesuai tutorial: gunakan ColorScheme dari Swatch dan set secondary.
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(secondary: Colors.blueAccent[400]),
      ),
      // Penting: jangan pakai const di sini karena MyHomePage tidak const.
      home: MyHomePage(),
    );
  }
}
