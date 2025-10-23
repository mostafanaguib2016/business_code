import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class MainAppbar extends StatelessWidget {
  const MainAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    // var size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPaddings.p16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.menu,color: ColorManager.black,),
              Container(
                padding: EdgeInsets.all(AppPaddings.p8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.s12),
                  border: Border.all(
                    color: ColorManager.borderGrey,
                  )
                ),
                child: Icon(Icons.search,color: ColorManager.black,),
              )
            ],
          )
        ],
      ),
    );
  }
}
