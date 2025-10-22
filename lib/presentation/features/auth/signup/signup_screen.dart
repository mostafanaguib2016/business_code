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

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  TextEditingController firstNameController = TextEditingController();
  TextEditingController secondNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorManager.white,
        extendBody: true,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LoginAppBar(),
                  const SizedBox(height: AppSizes.s24,),
                  Row(
                    children: [
                      // const SizedBox(width: AppSizes.s16,),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.firstName,
                              style: getBoldStyle(color: ColorManager.black,fontSize: FontSize.s14),
                            ),
                            const SizedBox(height: AppSizes.s8,),
                            CustomTextFormField(
                              hintText: AppStrings.firstName,
                              borderColor: ColorManager.borderGrey,
                              controller: firstNameController,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSizes.s8,),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.secondName,
                              style: getBoldStyle(color: ColorManager.black,fontSize: FontSize.s14),
                            ),
                            const SizedBox(height: AppSizes.s8,),
                            CustomTextFormField(
                              hintText: AppStrings.secondName,
                              borderColor: ColorManager.borderGrey,
                              controller: secondNameController,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSizes.s16,),
                    ],
                  ),
                  const SizedBox(height: AppSizes.s16,),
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
                  Text(
                    AppStrings.confirmPassword,
                    style: getBoldStyle(color: ColorManager.black,fontSize: FontSize.s14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSizes.s8,),
                  CustomTextFormField(
                    hintText: AppStrings.enterPassword,
                    iconWithLine: false,
                    controller: confirmPasswordController,
                    borderColor: ColorManager.borderGrey,
                    validator: (value) {
                      if (value!.trim().isEmpty) {
                        return AppStrings.passwordRequired;
                      }
                      return null;
                    },
                    obscureText: confirmPasswordVisible,
                    changePassword: () {
                      setState(() {
                        confirmPasswordVisible = !confirmPasswordVisible;
                      });
                    },
                    suffixIcon: !confirmPasswordVisible
                        ? Icon(
                      Icons.visibility,
                      color: ColorManager.black,
                    )
                        : Icon(
                      Icons.visibility_off,
                      color: ColorManager.black,
                    ),
                  ),
                  const SizedBox(height: AppSizes.s30,),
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
                            AppStrings.createAccount,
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
                        Navigator.pushReplacementNamed(context, Routes.loginRoute);
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.alreadyHaveAccount,
                            style: getRegularStyle(
                              color: ColorManager.txtBlack,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            AppStrings.login,
                            style: getRegularStyle(
                              color: ColorManager.secondary,
                              fontSize: FontSize.s14,
                            ).copyWith(decoration: TextDecoration.underline,decorationColor: ColorManager.blue),
                          ),
                        ],
                      )
                  ),
                  const SizedBox(height: AppSizes.s16,),
                ],
              ),
            ),
          ),
        )
    );
  }
}
