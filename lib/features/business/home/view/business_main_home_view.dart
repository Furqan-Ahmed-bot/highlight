import 'package:flutter/services.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/features/business/home/view/business_home_app_bar.dart';
import 'package:highlight/features/business/home/view/business_main_drawer.dart';
import 'package:highlight/features/business/home/view/business_main_nav_bar.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessMainHomeView extends ConsumerWidget {
  BusinessMainHomeView({super.key});

  final GlobalKey<ScaffoldState> mainHomeKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(businessMainHomeProvider);
    final popTime = ref.watch(popInvokeTime);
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
          child: BusinessHomeAppBar(
            mainHomeKey: mainHomeKey,
          ),
        ),
        body: businesshomeFragments[currentIndex].body,
        drawer: BusinessHomeDrawer(
          mainHomeKey: mainHomeKey,
        ),
        bottomNavigationBar: const SafeArea(child: BusinessHomeNavBar()),
      ),
    );
  }
}
