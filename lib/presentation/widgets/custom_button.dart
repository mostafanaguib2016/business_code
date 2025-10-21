import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final Color? bgColor;
  final Color? borderColor;
  final double? vertical;
  final double? horizontal;
  final Widget child;
  final Function()? onTap;
  final double? width;
  final double? height;
  final double? radius;
  final bool? enabled;
  const CustomButton({
    super.key,
    this.bgColor,
    this.vertical,
    this.horizontal,
    this.onTap,
    required this.child,
    this.height,
    this.width, this.radius, this.enabled, this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 343.w, // ,
        height: height ?? 55.h,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: horizontal ?? 0,vertical: vertical ?? 0),
        decoration: BoxDecoration(
          // color: bgColor ?? Colors.transparent,
          gradient: LinearGradient(
            colors: [
              Color(0xFF66A19C),
              Color(0xFF92B8B4),
            ],
          ),
          borderRadius: BorderRadius.circular(radius ?? AppSizes.s12),
          border: Border.all(
            color: borderColor ?? ColorManager.secondary,
            width: 1,
          ),
        ),
        child: child,
      ),
    );
  }
}
