import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class FlutterDesignApp extends StatelessWidget {
  const FlutterDesignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Design',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}
