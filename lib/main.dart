import 'package:flutter/material.dart';
import 'pages/tratamento_page.dart';

void main() {
  runApp(const LutarARApp());
}

class LutarARApp extends StatelessWidget {
  const LutarARApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LutarAR',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
      ),
      home: TratamentoPage(),
    );
  }
}