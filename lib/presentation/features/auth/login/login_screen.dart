import 'package:bussiness_code/presentation/features/auth/login/login_appbar.dart';
import 'package:bussiness_code/presentation/resources/app_strings.dart';
import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/font_manager.dart';
import 'package:bussiness_code/presentation/resources/routes_manager.dart';
import 'package:bussiness_code/presentation/resources/styles_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:bussiness_code/presentation/widgets/custom_button.dart';
import 'package:bussiness_code/presentation/widgets/text_form_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool passwordVisible = true;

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
              const LoginAppBar(),
              const SizedBox(height: AppSizes.s24,),
              Text(
                AppStrings.email,
                style: getBoldStyle(color: ColorManager.txtBlack,fontSize: FontSize.s14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.s8,),
              CustomTextFormField(
                hintText: AppStrings.enterEmail,
                iconWithLine: false,
                controller: emailController,
                borderColor: ColorManager.borderGrey,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return AppStrings.emailRequired;
                  }
                  return null;
                },
                suffixIcon: Icon(
                  Icons.email,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSizes.s16,),
              Text(
                AppStrings.password,
                style: getBoldStyle(color: ColorManager.txtBlack,fontSize: FontSize.s14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.s8,),
              CustomTextFormField(
                hintText: AppStrings.enterPassword,
                iconWithLine: false,
                controller: passwordController,
                borderColor: ColorManager.borderGrey,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return AppStrings.emailRequired;
                  }
                  return null;
                },
                obscureText: passwordVisible,
                changePassword: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
                suffixIcon: !passwordVisible
                    ? Icon(
                  Icons.visibility,
                  color: ColorManager.black,
                )
                    : Icon(
                  Icons.visibility_off,
                  color: ColorManager.black,
                ),
              ),

              const SizedBox(height: AppSizes.s16,),
              GestureDetector(
                onTap: (){
                  // Navigator.pushNamed(context, Routes.forgetPasswordRoute);
                },
                child: Container(
                  alignment: AlignmentDirectional.centerEnd,
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 5),
                  child: Text(
                    AppStrings.forgetPassword,
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.secondary,
                    ),
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.s16,),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomButton(
                      onTap: (){
                        Navigator.pushReplacementNamed(context, Routes.mainRoute);
                      },
                      height: AppSizes.s60,
                      radius: AppSizes.s48,
                      // bgColor: ColorManager.secondary,
                      child: Text(
                        AppStrings.login,
                        style: getRegularStyle(
                            color: ColorManager.white,fontSize: FontSize.s16
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.s16,),
              GestureDetector(
                  onTap: (){
                    Navigator.pushNamed(context, Routes.signupRoute);
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.donotHaveAccount,
                        style: getRegularStyle(
                          color: ColorManager.txtBlack,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        AppStrings.signUp,
                        style: getRegularStyle(
                          color: ColorManager.secondary,
                          fontSize: FontSize.s14,
                        ).copyWith(decoration: TextDecoration.underline,decorationColor: ColorManager.blue),
                      ),
                    ],
                  )
              ),
              const SizedBox(height: AppSizes.s40,),

            ],
          ),
        ),
      ),
    );
  }
}
