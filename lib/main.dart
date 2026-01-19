import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_codeedex/features/login/controller/auth_controller.dart';
import 'package:task_codeedex/features/login/view/login_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthController()),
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
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home:  LoginPage(),
    );
  }
}
