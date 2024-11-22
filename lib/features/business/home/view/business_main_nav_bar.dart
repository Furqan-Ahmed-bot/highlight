// CustomNavBar

// ignore_for_file: deprecated_member_use

import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class BusinessHomeNavBar extends ConsumerWidget {
  const BusinessHomeNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(businessMainHomeProvider);
    final controller = ref.read(businessMainHomeProvider.notifier);

    return Container(
      margin: EdgeInsets.only(
        top: 0.016.sh,
        bottom: 0.035.sh,
        right: 0.055.sw,
        left: 0.055.sw,
      ),
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (value) {
            if (value == 2) {
              Navigator.pushNamed(
                context,
                RouteName.businessCreateJob,
              );
            } else {
              controller.setIndex(value);
            }
          },
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          selectedItemColor: context.onPrimary,
          unselectedItemColor: context.onPrimary.withOpacity(0.5),
          showUnselectedLabels: true,
          showSelectedLabels: true,
          selectedLabelStyle: GoogleFonts.lato(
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
            businesshomeFragments.length,
            (i) => BottomNavigationBarItem(
              icon: SizedBox(
                height: 24.h,
                width: 24.w,
                child: !businesshomeFragments[i].icon.contains('svg')
                    ? Image.asset(
                        businesshomeFragments[i].icon,
                        color: context.onPrimary.withOpacity(0.5),
                      )
                    : SvgPicture.asset(
                        businesshomeFragments[i].icon,
                        color: context.onPrimary.withOpacity(0.5),
                      ),
              ),
              activeIcon: SizedBox(
                height: 24.h,
                width: 24.w,
                child: SvgPicture.asset(
                  businesshomeFragments[i].activeIcon,
                ),
              ),
              label: businesshomeFragments[i].label,
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}
