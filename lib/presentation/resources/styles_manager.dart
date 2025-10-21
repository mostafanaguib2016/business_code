import 'package:bussiness_code/presentation/resources/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


TextStyle _getTextStyle(double fontSize, FontWeight fontWeight, Color color) {
  return GoogleFonts.robotoCondensed(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight
  );
}

TextStyle _getIBMTextStyle(double fontSize, FontWeight fontWeight, Color color) {
  return GoogleFonts.ibmPlexSansArabic(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight
  );
}

// regular style

TextStyle getRegularStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.regular, color);
}

// medium style

TextStyle getMediumStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.medium, color);
}

// medium style

TextStyle getLightStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.light, color);
}

// bold style

TextStyle getBoldStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color);
}

// semibold style

TextStyle getSemiBoldStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, FontWeightManager.semiBold, color);
}

// regular style

TextStyle getIBMRegularStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getIBMTextStyle(fontSize, FontWeightManager.regular, color);
}

// medium style

TextStyle getIBMMediumStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getIBMTextStyle(fontSize, FontWeightManager.medium, color);
}

// medium style

TextStyle getIBMLightStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getIBMTextStyle(fontSize, FontWeightManager.light, color);
}

// bold style

TextStyle getIBMBoldStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getIBMTextStyle(fontSize, FontWeightManager.bold, color);
}

// semibold style

TextStyle getIBMSemiBoldStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getIBMTextStyle(fontSize, FontWeightManager.semiBold, color);
}