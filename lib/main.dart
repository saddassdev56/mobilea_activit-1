import 'package:flutter/material.dart';

import 'views/pages/home_page.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Streaming App',

      theme: ThemeData(fontFamily: 'Roboto'),

      home: HomePage(),
    );
  }
}
