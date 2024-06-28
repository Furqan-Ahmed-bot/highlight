import 'package:flutter/services.dart';
import 'package:highlight/resources/basic_export.dart';

class AppTheme {
  static ThemeData themeData = ThemeData(
    splashFactory: NoSplash.splashFactory,
    splashColor: Colors.transparent,
    colorScheme: AppColor.lightScheme,
    textTheme: GoogleFonts.latoTextTheme(AppText.theme),
    scaffoldBackgroundColor: AppColor.lightScheme.background,
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        shadowColor: MaterialStatePropertyAll(
          AppColor.lightScheme.onPrimary.withOpacity(
            0.2,
          ),
        ),
        overlayColor: MaterialStatePropertyAll(
          AppColor.lightScheme.onPrimary.withOpacity(
            0.2,
          ),
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
            statusBarIconBrightness: Brightness.dark,
            statusBarColor: AppColor.lightScheme.background),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        surfaceTintColor: Colors.transparent),
    buttonTheme: ButtonThemeData(
      colorScheme: AppColor.lightScheme,
//       hoverColor: AppColor.lightScheme.primary.withOpacity(0.5),
// splashColor: AppColor.lightScheme.primary.withOpacity(0.5),
    ),
    iconTheme: IconThemeData(
      color: AppColor.lightScheme.primary,
    ),
    tabBarTheme: TabBarTheme(
      tabAlignment: TabAlignment.fill,
      dividerColor: Colors.transparent,
      unselectedLabelStyle: AppText.theme.titleMedium?.copyWith(
        fontWeight: FontWeight.w900,
        color: AppColor.lightScheme.onBackground,
      ),
      labelStyle: AppText.theme.titleMedium?.copyWith(
        fontWeight: FontWeight.w900,
        color: AppColor.lightScheme.onPrimary,
      ),
      labelPadding: EdgeInsets.zero,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: AppColor.lightScheme.secondary,
        borderRadius: BorderRadius.circular(4.r),
      ),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: AppColor.lightScheme.primary,
      cancelButtonStyle: ButtonStyle(
          foregroundColor:
              MaterialStatePropertyAll(AppColor.lightScheme.onPrimary)),
      confirmButtonStyle: ButtonStyle(
          foregroundColor:
              MaterialStatePropertyAll(AppColor.lightScheme.onPrimary)),
      weekdayStyle: AppText.theme.titleMedium?.copyWith(
        color: AppColor.lightScheme.onPrimary,
        fontWeight: FontWeight.bold,
      ),
      dayBackgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
        if (states.contains(MaterialState.selected)) {
          return AppColor.lightScheme.secondary;
        }

        return null;
      }),
      yearForegroundColor:
          MaterialStatePropertyAll(AppColor.lightScheme.onPrimary),
      dayForegroundColor:
          MaterialStatePropertyAll(AppColor.lightScheme.onPrimary),
      headerForegroundColor: AppColor.lightScheme.onPrimary,
    ),
  );
}
