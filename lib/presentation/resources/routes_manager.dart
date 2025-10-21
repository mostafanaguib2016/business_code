import 'package:bussiness_code/presentation/features/auth/login/login_screen.dart';
import 'package:bussiness_code/presentation/features/auth/signup/signup_screen.dart';
import 'package:bussiness_code/presentation/features/main/main_screen.dart';
import 'package:bussiness_code/presentation/resources/app_strings.dart';
import 'package:flutter/material.dart';

class Routes{
  static const String loginRoute = "/login";
  static const String signupRoute = "/signup";
  static const String mainRoute = "/main";

}

class RouteGenerator{

  static Route<dynamic> getRoute(RouteSettings settings){
    switch(settings.name){
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_)=>const LoginScreen());
      case Routes.signupRoute:
        return MaterialPageRoute(builder: (_)=>const SignupScreen());
      case Routes.mainRoute:
        return MaterialPageRoute(builder: (_)=>const MainScreen());
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute(){
    return MaterialPageRoute(builder: (_) => Scaffold(
      appBar: AppBar(title: const Text(AppStrings.noRouteFound),),
      body: const Center(child: Text(AppStrings.noRouteFound),),
    ));
  }

}