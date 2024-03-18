import 'package:flutter/services.dart';
import 'package:highlight/features/home/provider/user_main_home_provider.dart';
import 'package:highlight/features/home/view/main_app_bar.dart';
import 'package:highlight/features/home/view/main_drawer.dart';
import 'package:highlight/features/home/view/main_nav_bar.dart';
import 'package:highlight/resources/basic_export.dart';

class MainHomeView extends ConsumerWidget {
  MainHomeView({super.key});

  final GlobalKey<ScaffoldState> mainHomeKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(mainHomeProvider);
    final popTime = ref.watch(popInvokeTime);
    final homeFragments = AppConfig.userType == UserType.athlete
        ? athletehomeFragments
        : businesshomeFragments;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        final currentTime = DateTime.now();
        if (popTime != null && currentTime.difference(popTime).inSeconds < 2) {
          SystemNavigator.pop();
        } else if (popTime == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              duration: Duration(seconds: 2),
              content: Text("Click again to exit the app"),
            ),
          );
          ref.read(popInvokeTime.notifier).update((state) => currentTime);
          Future.delayed(
            const Duration(seconds: 2),
            () => ref.read(popInvokeTime.notifier).update((state) => null),
          );
        }
      },
      child: Scaffold(
        key: mainHomeKey,
        appBar: PreferredSize(
          preferredSize: Size(1.sw, 55.h),
          child: CustomMainAppBar(
            mainHomeKey: mainHomeKey,
          ),
        ),
        body: homeFragments[currentIndex].body,
        // extendBody: currentIndex == 0,
        // drawer: MainHomeDrawer(
        //   mainHomeKey: mainHomeKey,
        // ),
        bottomNavigationBar: const SafeArea(child: CustomNavBar()),
      ),
    );
  }
}
