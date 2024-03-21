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
    textSelectionTheme: TextSelectionThemeData(
      selectionHandleColor: AppColor.lightScheme.primary,
      cursorColor: AppColor.lightScheme.primary,
      selectionColor: AppColor.lightScheme.primary.withOpacity(0.3),
    ),
    appBarTheme: const AppBarTheme(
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
        backgroundColor: AppColor.lightScheme.background,
        // cancelButtonStyle: ElevatedButton.styleFrom(

        //     foregroundColor: AppColor.lightScheme.onSecondary,
        //     padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10),
        //     textStyle: AppText.theme.titleMedium?.copyWith(color: AppColor.lightScheme.primary),
        //     backgroundColor: AppColor.lightScheme.background),
        // confirmButtonStyle: ElevatedButton.styleFrom(
        //     padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10),
        //     textStyle: AppText.theme.titleMedium?.copyWith(color: AppColor.lightScheme.primary),
        //     foregroundColor: AppColor.lightScheme.onSecondary,
        //     backgroundColor: AppColor.lightScheme.secondary),
        // dayBackgroundColor: MaterialStateProperty.resolveWith<Color?>((states) {
        //   if (states.contains(MaterialState.selected)) {
        //     return AppColor.lightScheme.secondary;
        //   }

        //   return null;
        // }),
        // yearForegroundColor:
        //     MaterialStatePropertyAll(AppColor.lightScheme.onSecondary),
        // dayForegroundColor:
        //     MaterialStatePropertyAll(AppColor.lightScheme.onSecondary),
        headerForegroundColor: AppColor.lightScheme.primary),
  );
}
