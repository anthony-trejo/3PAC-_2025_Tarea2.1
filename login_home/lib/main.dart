import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_home/pages/home_page.dart';
import 'package:login_home/pages/login_page.dart';
import 'package:login_home/pages/register_page.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: GoRouter(
        initialLocation: '/login',
        routes: [
          GoRoute(
            name: 'home',
            path: '/home',
            builder: (context, state) {
              return HomePage();
            },
          ),
          GoRoute(
            name: 'login',
            path: '/login',
            builder: (context, state) {
              return LoginPage();
            },
            routes: [
              GoRoute(
                name: 'register',
                path: '/register',
                builder: (context, state) {
                  return RegisterPage();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
