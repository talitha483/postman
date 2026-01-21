import 'package:flutter/material.dart';
import 'package:postman/views/dashboard.dart';
import 'package:postman/views/login_view.dart';
import 'views/register_kasir_view.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const RegisterKasirView(),
        '/login': (context) => const LoginView(),
        '/dashboard': (context) => const DashboardView(),
      },
    )
  );
}

  