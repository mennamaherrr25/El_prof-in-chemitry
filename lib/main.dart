import 'package:firebase_core/firebase_core.dart';
import 'package:youtube_player_test/features/login/presentation/views/loginAs.dart';
import 'firebase_options.dart';

import 'package:flutter/material.dart';
import 'package:youtube_player_test/features/home/presentation/views/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Peace Cake',
      theme: ThemeData(fontFamily: 'Inter'),
      home: LoginAs()
     // HomeView(),
    );
  }
}
