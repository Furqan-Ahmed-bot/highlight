import 'package:highlight/resources/basic_export.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  // WidgetsFlutterBinding.ensureInitialized();

  runApp(const ProviderScope(child: MyApp()));
  Stripe.publishableKey =
      'pk_test_51PIVq9CuPDpzvWxoTisGMf02ApKk6Eq8avPT7nrqN4OQBdOTqeqaDI4ilXEPLPvEa5y6V70kjUFWY8H7acOKdDPT00KKIJ3wU1';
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
          initialRoute: RouteName.splash,
        );
      },
    );
  }
}
