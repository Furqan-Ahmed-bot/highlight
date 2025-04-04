// CustomNavBar

// ignore_for_file: prefer_const_constructors, sort_child_properties_last, unnecessary_brace_in_string_interps

import 'package:highlight/features/athlete/home/provider/athlete_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../others/provider/notification_count_provider.dart';
import '../../../others/provider/notification_provider.dart';
import '../../../others/view/athlete_notificationsview.dart';
import '../../athlete_create_profile/view/athlete_create_profile_attachment_view.dart';

class AthleteHomeAppBar extends ConsumerWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const AthleteHomeAppBar({super.key, required this.mainHomeKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(athleteMainHomeProvider);
    final notificationCount = ref.watch(notificationProvider).notificationcount;
    final notificationprovider = ref.watch(notificationProvider.notifier);
    G.Log(notificationCount);

    return AppBar(
      // toolbarHeight: 78.h,
      automaticallyImplyLeading: false,
      leadingWidth: 0.169.sw,
      titleSpacing: 0.w,
      leading: Container(
        margin: EdgeInsets.only(left: 0.055.sw, top: 5, bottom: 5, right: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [BoxShadow(blurRadius: 8, offset: const Offset(0, 0), spreadRadius: 0, color: Colors.black.withOpacity(0.1))],
        ),
        child: IconButton(
            onPressed: () {
              mainHomeKey.currentState?.openDrawer();
            },
            style: IconButton.styleFrom(
                fixedSize: Size(38.w, 38.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: const EdgeInsets.all(7),
                backgroundColor: context.onPrimary),
            icon: SvgPicture.asset(AppAssets.svg.drawer)),
      ),
      centerTitle: currentIndex != 0,
      title: currentIndex == 0
          ? Row(
              children: [
                10.w.horizontalSpace,
                SvgPicture.asset(AppAssets.svg.appTitle),
              ],
            )
          : Text(
              athletehomeFragments[currentIndex].title,
              style: context.titleMedium.copyWith(
                color: context.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
      actions: [
        // if (currentIndex == 0)
        // SizedBox.fromSize(
        //   size: Size(28.w, 28.h),
        //   child: IconButton(
        //     onPressed: () => Navigator.pushNamed(
        //       context,
        //       RouteName.athleteHomeSearch,
        //     ),
        //     style: IconButton.styleFrom(
        //       fixedSize: Size(24.w, 24.h),
        //       padding: EdgeInsets.zero,
        //     ),
        //     icon: SvgPicture.asset(
        //       AppAssets.svg.search,
        //     ),
        //   ),
        // ),
        if (currentIndex == 4)
          SizedBox.fromSize(
            size: Size(28.w, 28.h),
            child: IconButton(
              onPressed: () => Navigator.pushNamed(
                context,
                RouteName.athleteEditProfile,
              ),
              style: IconButton.styleFrom(
                fixedSize: Size(24.w, 24.h),
                padding: EdgeInsets.zero,
              ),
              icon: SvgPicture.asset(
                AppAssets.svg.editProfile,
              ),
            ),
          ),
        10.w.horizontalSpace,
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: GestureDetector(
            onTap: () {
              notificationprovider.makecountzero();
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AthleteNotificationsView()
                      // AthleteNotificationsView()

                      ));
            },
            child: SizedBox(
              height: 50,
              width: 30.w,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Icon(
                        Icons.notifications,
                        color: Color(0XFF172671),
                      ),
                    ),
                  ),
                  Positioned(
                      top: 0.w,
                      right: 0.5.w,
                      child: notificationCount == 0
                          ? Container()
                          : Container(
                              width: 10,
                              height: 10,
                              child: Center(
                                  child: Padding(
                                padding: const EdgeInsets.all(0.1),
                                child: Text(
                                  '${notificationCount}',
                                  style: TextStyle(fontSize: 8, color: Colors.white),
                                ),
                              )),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(30.w),
                              ),
                            ))
                ],
              ),
            ),
          ),
        ),

        // SizedBox.fromSize(
        //   size: Size(28.w, 28.h),
        //   child: IconButton(
        //     onPressed: (){
        //        Navigator.push(context, MaterialPageRoute(builder: (context) => AthleteNotificationsView()));
        //     },
        //     style: IconButton.styleFrom(
        //       fixedSize: Size(28.w, 28.h),
        //       padding: EdgeInsets.zero,
        //     ),
        //     icon: SvgPicture.asset(
        //       AppAssets.svg.notification,
        //     ),
        //   ),
        // ),
        0.055.sw.horizontalSpace,
      ],
    );
  }
}
