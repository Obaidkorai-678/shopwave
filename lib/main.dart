import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/common/widgets/bottom_bar.dart';
import 'package:shopwave/constants/app_theme.dart';
import 'package:shopwave/features/admin/screens/admin_screen.dart';
import 'package:shopwave/features/auth/screens/auth_screen.dart';
import 'package:shopwave/features/auth/services/auth_service.dart';
import 'package:shopwave/features/splash/screens/splash_screen.dart';
import 'package:shopwave/providers/user_provider.dart';
import 'package:shopwave/router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthService authService = AuthService();
  bool _showSplash = true;
  Timer? _splashTimer;

  @override
  void initState() {
    super.initState();
    authService.getUserData(context);
    _splashTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  @override
  void dispose() {
    _splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopWave',
      theme: AppTheme.light,
      onGenerateRoute: (settings) => generateRoute(settings),
      home: _showSplash
          ? const SplashScreen()
          : Provider.of<UserProvider>(context).user.token.isNotEmpty
              ? Provider.of<UserProvider>(context).user.type == 'user'
                  ? const BottomBar()
                  : const AdminScreen()
              : const AuthScreen(),
    );
  }
}