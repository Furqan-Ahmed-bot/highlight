import 'package:highlight/resources/basic_export.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, c) {
        return MaterialApp(
          theme: AppTheme.themeData,
          title: 'Highlight',
          onGenerateRoute: (settings) => Routes.onGenerateRoute(settings),
          debugShowCheckedModeBanner: false,
          initialRoute: RouteName.businessMainHome,
          // initialRoute: RouteName.mainHome,
        );
      },
    );
  }
}
