import 'package:flutter/material.dart';


class ThemeDimensions {
  ThemeDimensions._();

  // ── Spacing scale ─────────────────────────────────────
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double space12 = 12;
  static const double spaceMd = 16;
  static const double space20 = 20;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double space40 = 40;
  static const double space48 = 48;
  static const double space64 = 64;

  
  static const double gutterMobile = 12; 
  static const double gutter = 16; 
  static const double gutterTablet = 24;
  static const double gutterDesktop = 32;

  static const double marginMobile = 16;
  static const double margin = 16;
  static const double marginTablet = 32;
  static const double marginDesktop = 48;

  static const double contentMaxWidth = 1280;


  static const double radiusCard = 16; 
  static const double radiusMedium = 12; 
  static const double radiusButton = 12;
  static const double radiusInput = 12;
  static const double radiusPill = 999; 


  static const double radiusSm = 6; 
  static const double radiusBase = radiusMedium; 
  static const double radiusMd = radiusMedium;
  static const double radiusLg = radiusCard;
  static const double radiusXl = radiusCard; 
  static const double radiusFull = radiusPill;

  static const BorderRadius borderRadiusCard = BorderRadius.all(
    Radius.circular(radiusCard),
  );
  static const BorderRadius borderRadiusMedium = BorderRadius.all(
    Radius.circular(radiusMedium),
  );
  static const BorderRadius borderRadiusButton = BorderRadius.all(
    Radius.circular(radiusButton),
  );
  static const BorderRadius borderRadiusInput = BorderRadius.all(
    Radius.circular(radiusInput),
  );
  static const BorderRadius borderRadiusPill = BorderRadius.all(
    Radius.circular(radiusPill),
  );

  
  static const BorderRadius borderRadiusSm = BorderRadius.all(
    Radius.circular(radiusSm),
  );
  static const BorderRadius borderRadiusBase = borderRadiusMedium;
  static const BorderRadius borderRadiusMd = borderRadiusMedium;
  static const BorderRadius borderRadiusLg = borderRadiusCard;
  static const BorderRadius borderRadiusXl = borderRadiusCard;
  static const BorderRadius borderRadiusFull = borderRadiusPill;


  static const double buttonHeight = 44;
  static const double inputHeight = 44;
  static const double inputHorizontalPadding = 14;
  static const double chipHeight = 32;
  static const double checkboxFrame = 20;
  static const double touchTarget = 44; 
  static const double navBarHeight = 64;


  static const List<BoxShadow> shadowTier1 = [
    BoxShadow(color: Color(0x0A0F172A), offset: Offset(0, 1), blurRadius: 3),
    BoxShadow(
      color: Color(0x080F172A),
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: -1,
    ),
  ];

  static const List<BoxShadow> shadowTier2 = [
    BoxShadow(
      color: Color(0x0D0F172A),
      offset: Offset(0, 10),
      blurRadius: 15,
      spreadRadius: -3,
    ),
    BoxShadow(
      color: Color(0x080F172A),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -4,
    ),
  ];

  static const List<BoxShadow> shadowTier3 = [
    BoxShadow(color: Color(0x290F172A), offset: Offset(0, 16), blurRadius: 40),
  ];

  /// Dark-mode elevated nodes: diffuse emerald-tinted glow.
  static const List<BoxShadow> shadowDarkTier2 = [
    BoxShadow(
      color: Color(0x0F10B981),
      offset: Offset(0, 10),
      blurRadius: 25,
      spreadRadius: -5,
    ),
  ];


  static const Color overlayScrim = Color(0x990F172A);
}


class ThemeBreakpoints {
  ThemeBreakpoints._();

  static const double compact = 320; 
  static const double mobile = 360; 
  static const double tablet = 600; 
  static const double desktop = 840; 
  static const double largeDesktop = 1200; 

  static double gutterFor(double width) {
    if (width >= desktop) return ThemeDimensions.gutterDesktop;
    if (width >= tablet) return ThemeDimensions.gutterTablet;
    if (width >= mobile) return ThemeDimensions.gutter;
    return ThemeDimensions.gutterMobile;
  }

  static double marginFor(double width) {
    if (width >= desktop) return ThemeDimensions.marginDesktop;
    if (width >= tablet) return ThemeDimensions.marginTablet;
    return ThemeDimensions.marginMobile;
  }
}
