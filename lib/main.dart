import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider1/provider/provider.dart';

import 'faviorate/faviorate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavouriteProvider()),
      ],
      child: MaterialApp(
        home: FaviorateScreem(),
      ),
    );
  }
}