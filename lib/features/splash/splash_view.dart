import 'package:highlight/features/auth/provider/auth_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../services/notificationServices.dart';

class SplashView extends ConsumerStatefulWidget {
  const SplashView({super.key});

  @override
  ConsumerState<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends ConsumerState<SplashView> {
  //  final notificationServices = FireBaseNotificationServices();
  @override
  void initState() {
    // notificationServices.requestNotificationPermission();
    // notificationServices.forgroundMessage();
    // notificationServices.firebaseInit(context);
    // notificationServices.setupInteractMessage(context);
    super.initState();
    onSplashInit();
  }

  void onSplashInit() async {
    // await Future.delayed(
    //   const Duration(seconds: 1),
    //   () => Navigator.popAndPushNamed(context, RouteName.selectUser),
    // );
    ref.read(authStateProvider.notifier).autoLogin(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(
            AppAssets.images.splash,
          ),
        ),
      ),
      child: const Scaffold(
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
