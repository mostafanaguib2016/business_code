import 'package:bussiness_code/helper/shared_prefs.dart';
import 'package:bussiness_code/presentation/resources/app_strings.dart';
import 'package:bussiness_code/presentation/resources/routes_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final loggedIn = await SharedPrefsHelper.isLoggedIn();
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    if (loggedIn) {
      Navigator.pushReplacementNamed(context, Routes.mainRoute);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      extendBody: true,
      body: Center(
          child: Column(

            children: [
              Text(AppStrings.welcome),
              SizedBox(height: AppSizes.s16,),
              CircularProgressIndicator(),
            ],
          )),
    );
  }
}
