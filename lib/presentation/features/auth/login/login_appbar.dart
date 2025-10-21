import 'package:bussiness_code/presentation/resources/app_strings.dart';
import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/font_manager.dart';
import 'package:bussiness_code/presentation/resources/styles_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class LoginAppBar extends StatelessWidget {
  const LoginAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // const SizedBox(width: AppSizes.s40,),
            Text(
              "EN",
              style: getMediumStyle(color: ColorManager.txtBlack,fontSize: FontSize.s16),
              textAlign: TextAlign.center,
            ),
            GestureDetector(
              onTap: (){
                Navigator.pop(context);
              },
              child: Container(
                // alignment: AlignmentDirectional.bottomEnd,
                padding: const EdgeInsets.all(AppPaddings.p4),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.secondary,
                    )
                ),
                margin: const EdgeInsets.symmetric(vertical: AppSizes.s10),
                child: const Icon(Icons.close,size: AppSizes.s24,weight: 28,),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.s20,),
        Container(
          height: AppSizes.s200,
          width: size.width,
          margin: EdgeInsets.symmetric(horizontal: AppMargins.m8),
          decoration: BoxDecoration(
              color: ColorManager.bgGrey,
              borderRadius: BorderRadius.circular(24)
          ),
          child: Center(
            child: Text(
              AppStrings.welcome,
              style: getBoldStyle(color: ColorManager.txtBlack,fontSize: FontSize.s24),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
