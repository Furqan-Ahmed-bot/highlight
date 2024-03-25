// CustomNavBar

import 'package:highlight/features/athlete/home/provider/user_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class CustomNavBar extends ConsumerWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final currentIndex = ref.watch(mainHomeProvider);
    final controller = ref.read(mainHomeProvider.notifier);
    final homeFragments = AppConfig.userType == UserType.athlete
        ? athletehomeFragments
        : businesshomeFragments;

    return Container(
      margin: EdgeInsets.only(
        top: 0.016.sh,
        bottom: 0.035.sh,
        right: 0.055.sw,
        left: 0.055.sw,
      ),
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (value) => controller.setIndex(value),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          selectedItemColor: colors.onPrimary,
          unselectedItemColor: colors.onPrimary.withOpacity(0.5),
          showUnselectedLabels: true,
          showSelectedLabels: true,
          selectedLabelStyle:  GoogleFonts.lato(
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
          ),
          unselectedLabelStyle: GoogleFonts.lato(
            fontSize: 11.sp,
            fontWeight: FontWeight.w400,
          ),
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          iconSize: 28.sp,


          type: BottomNavigationBarType.fixed,

          items: List.generate(
            homeFragments.length,
            (i) => BottomNavigationBarItem(
              icon: SizedBox(
                  height: 24.h,
                  width: 24.w,
                  child: !homeFragments[i].icon.contains('svg')
                      ? Image.asset(
                          homeFragments[i].icon,
                          color: colors.onPrimary.withOpacity(0.5),
                        )
                      : SvgPicture.asset(
                          homeFragments[i].icon,
                          color: colors.onPrimary.withOpacity(0.5),
                        ),),
              activeIcon: SizedBox(
                height: 24.h,
                width: 24.w,
                child: SvgPicture.asset(
                  homeFragments[i].activeIcon,
                ),
              ),
              label: homeFragments[i].label,
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}
