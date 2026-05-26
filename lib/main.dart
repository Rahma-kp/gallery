import 'package:flutter/material.dart';
import 'package:imagepicker/screens/home_screens.dart';
import 'package:provider/provider.dart';
import 'providers/image_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GalleryProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Picsum Gallery',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}