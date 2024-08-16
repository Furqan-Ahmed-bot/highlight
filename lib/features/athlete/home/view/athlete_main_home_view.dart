import 'package:flutter/services.dart';
import 'package:highlight/features/athlete/home/provider/athlete_main_home_provider.dart';
import 'package:highlight/features/athlete/home/view/athlete_home_app_bar.dart';
import 'package:highlight/features/athlete/home/view/athlete_main_drawer.dart';
import 'package:highlight/features/athlete/home/view/athlete_main_nav_bar.dart';
import 'package:highlight/resources/basic_export.dart';

class AthleteMainHomeView extends ConsumerWidget {
  AthleteMainHomeView({super.key});

  final GlobalKey<ScaffoldState> mainHomeKey = GlobalKey<ScaffoldState>();

  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(athleteMainHomeProvider);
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
          child: AthleteHomeAppBar(
            mainHomeKey: mainHomeKey,
          ),
        ),
        body: athletehomeFragments[currentIndex].body,
        drawer: AthleteHomeDrawer(
          mainHomeKey: mainHomeKey,
        ),
        bottomNavigationBar: const SafeArea(child: AthleteHomeNavBar()),
      ),
    );
  }
}
