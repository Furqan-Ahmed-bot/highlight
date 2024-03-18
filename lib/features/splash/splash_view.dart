import 'package:highlight/resources/basic_export.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    onSplashInit();
  }

  void onSplashInit() async {
    await Future.delayed(const Duration(seconds: 1),
        () => Navigator.popAndPushNamed(context, RouteName.selectUser));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Image.asset(
        AppAssets.images.splash,
        fit: BoxFit.cover,
      ),
    );
  }
}
