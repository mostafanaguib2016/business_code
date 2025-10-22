import 'package:bussiness_code/presentation/features/main/main_appbar.dart';
import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      extendBody: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MainAppbar(),

            ],
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: (){},
        child: Container(
          width: AppSizes.s60,
          height: AppSizes.s60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorManager.primary,
          ),
          child: Icon(Icons.camera_alt_outlined,color: ColorManager.white,),
        ),
      ),
    );
  }
}
