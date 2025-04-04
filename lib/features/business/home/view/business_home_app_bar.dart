// ignore_for_file: prefer_const_constructors, prefer_if_null_operators, sort_child_properties_last, unnecessary_brace_in_string_interps

import 'package:highlight/features/athlete/athlete_profile/view/athlete_my_profile_fragment_view.dart';
import 'package:highlight/features/business/business_profile/view/business_create_profile_personal_info_view.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../athlete/athlete_create_profile/view/athlete_create_profile_personal_info_view.dart';
import '../../../others/provider/notification_provider.dart';

class BusinessHomeAppBar extends ConsumerStatefulWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const BusinessHomeAppBar({super.key, required this.mainHomeKey});

  @override
  ConsumerState<BusinessHomeAppBar> createState() => _BusinessHomeAppBarState();
}

class _BusinessHomeAppBarState extends ConsumerState<BusinessHomeAppBar> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(businessMainHomeProvider);
    final notificationCount = ref.watch(notificationProvider).notificationcount;
    final notificationprovider = ref.watch(notificationProvider.notifier);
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
              widget.mainHomeKey.currentState?.openDrawer();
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
              businesshomeFragments[currentIndex].title,
              style: context.titleMedium.copyWith(
                color: context.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
      actions: [
        GestureDetector(
          onTap: () {
            notificationprovider.makecountzero();
            Navigator.pushNamed(
              context,
              RouteName.notifications,
            );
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
                notificationCount == 0
                    ? Container()
                    : Positioned(
                        top: 0.w,
                        right: 0.5.w,
                        child: Container(
                          width: 12,
                          height: 12,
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
                        ),
                      )
              ],
            ),
          ),
        ),
        0.055.sw.horizontalSpace,
      ],
    );
  }
}
