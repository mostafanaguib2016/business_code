import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:flutter/material.dart';


class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField(
      {this.controller,
        this.labelName,
        this.hintText,
        this.onChanged,
        this.hintStyle,
        this.textAlign = TextAlign.start,
        this.textColor,
        this.fillColor,
        this.fontSize,
        this.validator,
        this.keyboardType,
        this.obscureText = false,
        this.obscuringCharacter = '•',
        this.maxLength,
        this.maxLines = 1,
        this.withBorder = true,
        this.icon,
        this.iconWithLine = true,
        this.changePassword,
        this.suffixIcon,
        super.key, this.borderColor, this.enabled, this.fontWeight = FontWeight.w400});
  final TextEditingController? controller;
  final String? labelName;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextAlign textAlign;
  final Color? textColor;
  final Color? fillColor;
  final Color? borderColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String obscuringCharacter;
  final int? maxLength;
  final int? maxLines;
  final bool withBorder;
  final Widget? icon;
  final bool iconWithLine;
  final bool? enabled;
  final Widget? suffixIcon;
  final Function(String)? onChanged;
  final Function()? changePassword;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      obscuringCharacter: obscuringCharacter,
      textAlign: textAlign,
      onChanged: onChanged,
      enabled: enabled ?? true,
      textAlignVertical: TextAlignVertical.center,
      style: TextStyle(color: textColor, fontSize: fontSize,fontWeight: fontWeight),
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor ?? ColorManager.white,
        labelText: labelName,
        suffixIcon: icon ?? GestureDetector(
          onTap: changePassword,
          child: suffixIcon ??
              const Icon(
                Icons.visibility,
                color: Colors.transparent,
              ),
        ),
        labelStyle: TextStyle(color: ColorManager.txtGrey2),
        hintText: hintText,
        hintStyle:
        hintStyle ?? TextStyle(color: ColorManager.txtGrey2, fontSize: 14),
        contentPadding: const EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: borderColor ?? ColorManager.secondary)),
        disabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: borderColor ?? ColorManager.secondary)),
        focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: borderColor ?? const Color(0xFF35A2C5))),
        errorBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: borderColor ?? ColorManager.secondary)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: borderColor ?? ColorManager.txtGrey2)),
        border: InputBorder.none,
      ),
      validator: validator,
      textInputAction: TextInputAction.next,
      maxLength: maxLength,
      buildCounter: (context,
          {currentLength = 0, isFocused = false, maxLength = 1}) {
        return null;
      },
    );
  }
}
