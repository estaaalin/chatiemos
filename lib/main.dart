import 'package:flutter/material.dart';
import 'config/constants.dart';
import 'screens/auth_screen.dart';

import 'theme/app_theme.dart';

import 'screens/chat_screen.dart';
import 'services/firebase_service.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializa Firebase directamente
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.light,
      home: AuthScreen(
        onAuthSuccess: (user) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) =>
                  ChatScreen(roomId: 'room-general', roomName: 'Chat General'),
              settings: RouteSettings(arguments: {'userId': user.uid}),
            ),
          );
        },
      ),
    );
  }
}
