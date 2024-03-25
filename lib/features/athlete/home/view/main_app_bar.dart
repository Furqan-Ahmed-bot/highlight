// CustomNavBar

import 'package:highlight/features/athlete/home/provider/user_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class CustomMainAppBar extends ConsumerWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const CustomMainAppBar({super.key, required this.mainHomeKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    final currentIndex = ref.watch(mainHomeProvider);
    final homeFragments = AppConfig.userType == UserType.athlete
        ? athletehomeFragments
        : businesshomeFragments;

    return AppBar(
      // toolbarHeight: 78.h,
      automaticallyImplyLeading: false,
      leadingWidth: 0.169.sw,
      titleSpacing: 0.w,
      leading: Container(
        margin: EdgeInsets.only(left: 0.055.sw, top: 5, bottom: 5, right: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: [
            BoxShadow(
                blurRadius: 8,
                offset: const Offset(0, 0),
                spreadRadius: 0,
                color: Colors.black.withOpacity(0.1))
          ],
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
                backgroundColor: Theme.of(context).colorScheme.onPrimary),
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
              homeFragments[currentIndex].title,
              style: textStyles.titleMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
      actions: [
        if (currentIndex == 0)
          SizedBox.fromSize(
            size: Size(28.w, 28.h),
            child: IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, RouteName.athleteHomeSearch),
              style: IconButton.styleFrom(
                fixedSize: Size(24.w, 24.h),
                padding: EdgeInsets.zero,
              ),
              icon: SvgPicture.asset(
                AppAssets.svg.search,
              ),
            ),
          ),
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
        SizedBox.fromSize(
          size: Size(28.w, 28.h),
          child: IconButton(
            onPressed: () => Navigator.pushNamed(
              context,
              RouteName.notifications,
            ),
            style: IconButton.styleFrom(
              fixedSize: Size(28.w, 28.h),
              padding: EdgeInsets.zero,
            ),
            icon: SvgPicture.asset(
              AppAssets.svg.notification,
            ),
          ),
        ),
        0.055.sw.horizontalSpace,
      ],
    );
  }
}
