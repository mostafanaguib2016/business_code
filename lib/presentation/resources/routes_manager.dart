import 'package:bussiness_code/data/models/card_model.dart';
import 'package:bussiness_code/presentation/features/auth/login/login_screen.dart';
import 'package:bussiness_code/presentation/features/auth/signup/signup_screen.dart';
import 'package:bussiness_code/presentation/features/main/add_card/add_card_screen.dart';
import 'package:bussiness_code/presentation/features/main/details/card_details.dart';
import 'package:bussiness_code/presentation/features/main/main_screen.dart';
import 'package:bussiness_code/presentation/features/splash/splash_screen.dart';
import 'package:bussiness_code/presentation/resources/app_strings.dart';
import 'package:flutter/material.dart';

class Routes{
  static const String splash = "/splash";
  static const String loginRoute = "/login";
  static const String signupRoute = "/signup";
  static const String mainRoute = "/main";
  static const String addCard = "/addCard";
  static const String cardDetails = "/cardDetails";

}

class RouteGenerator{

  static Route<dynamic> getRoute(RouteSettings settings){
    switch(settings.name){
      case Routes.splash:
        return MaterialPageRoute(builder: (_)=>const SplashScreen());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_)=>const LoginScreen());
      case Routes.signupRoute:
        return MaterialPageRoute(builder: (_)=>const SignupScreen());
      case Routes.mainRoute:
        return MaterialPageRoute(builder: (_)=>const MainScreen());
      case Routes.addCard:
        return MaterialPageRoute(builder: (_)=>const AddCardScreen());
      case Routes.cardDetails:
        final card = settings.arguments as CardModel;
        return MaterialPageRoute(builder: (_)=>CardDetailsScreen(card: card));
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