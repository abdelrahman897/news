import 'package:flutter/material.dart';
import 'package:news/core/theme/app_colors.dart';

abstract class ThemeManager {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.white,
    primaryColor: AppColors.white,
    iconTheme: IconThemeData(color: AppColors.black),
    drawerTheme: DrawerThemeData(
      backgroundColor: AppColors.white,
      elevation: 0,
    ),
    canvasColor: AppColors.black,
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontFamily: 'Rubik',
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.white),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    ),
    dividerTheme: DividerThemeData(color: AppColors.black),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.white,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: AppColors.black,
      suffixIconColor: AppColors.black,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.black),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.black),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.black),
      ),
      hintStyle: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.black),
      ),
      filled: true,
      fillColor: AppColors.white,
    ),
    tabBarTheme: const TabBarTheme(
      indicatorColor: AppColors.black,
      tabAlignment: TabAlignment.start,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.black, width: 2),
        insets: EdgeInsets.symmetric(horizontal: 8),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      labelColor: AppColors.black,
      labelStyle: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.bold,
        fontFamily: 'Rubik',
      ),
      unselectedLabelStyle: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: 'Rubik',
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.black),
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w700,
        fontFamily: 'Cairo',
      ),
      titleLarge: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
      bodyMedium: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontFamily: 'Rubik',
      ),
      bodySmall: TextStyle(
        color: AppColors.grey,
        fontWeight: FontWeight.w500,
        fontFamily: 'Rubik',
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    scaffoldBackgroundColor: AppColors.black,
    primaryColor: AppColors.black,
    useMaterial3: true,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    dividerTheme: DividerThemeData(color: AppColors.white),
    iconTheme: IconThemeData(color: AppColors.white),
    drawerTheme: DrawerThemeData(
      backgroundColor: AppColors.black,
      elevation: 0,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.white,
      elevation: 0,
    ),
    canvasColor: AppColors.white,
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w400,
        fontFamily: 'Rubik',
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(AppColors.black),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: AppColors.black,
      suffixIconColor: AppColors.black,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.white),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.white),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.white),
      ),
      hintStyle: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.white),
      ),
      filled: true,
      fillColor: AppColors.black,
    ),
    tabBarTheme: const TabBarTheme(
      indicatorColor: AppColors.white,
      tabAlignment: TabAlignment.start,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.white, width: 2),
        insets: EdgeInsets.symmetric(horizontal: 8),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      labelColor: AppColors.white,
      labelStyle: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.bold,
        fontFamily: 'Rubik',
      ),
      unselectedLabelStyle: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontFamily: 'Rubik',
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.white),
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontFamily: 'Cairo',
      ),
      titleLarge: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontFamily: 'Cairo',
      ),
      bodyMedium: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.w400,
        fontFamily: 'Rubik',
      ),
      bodySmall: TextStyle(
        color: AppColors.grey,
        fontWeight: FontWeight.w500,
        fontFamily: 'Rubik',
      ),
    ),
  );
}
