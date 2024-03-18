import 'dart:io';

import 'package:highlight/features/home/provider/user_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class MainHomeDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const MainHomeDrawer({super.key,required this.mainHomeKey});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    final homeFragments = AppConfig.userType == UserType.athlete
        ? athletehomeFragments
        : businesshomeFragments;
 
    return Drawer(
      backgroundColor: colors.inverseSurface,
      width: 0.874.sw,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(50.r),
          topRight: Radius.circular(50.r),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.only(
            top: Platform.isIOS ? 51.h : 31.h, bottom: 21.h, right: 25.w),
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () {
                  mainHomeKey.currentState!.closeDrawer();
              },
              icon: Icon(
                Icons.close,
                color: colors.onSurface,
                size: 30.sp,
              ),
            ),
          ),
          0.021.sh.verticalSpace,
          Consumer(builder: (_, ref, v) {
            return Center(
              child: InkWell(
                onTap: () {
                 mainHomeKey.currentState!.closeDrawer();
                  ref.read(mainHomeProvider.notifier).setIndex(2);
                },
                child: Container(
                  height: 0.171.sh,
                  width: 0.171.sh,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 13,
                      color: colors.primaryContainer.withOpacity(0.73),
                    ),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      AppAssets.images.user1,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            );
          }),
          0.016.sh.verticalSpace,
          Text(
            "John Smith",
            style: textStyles.displayMedium?.copyWith(
              color: colors.onPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          0.006.sh.verticalSpace,
          Text(
            "john.smith@domain.com",
            style: textStyles.titleSmall?.copyWith(
              color: colors.onPrimary,
            ),
            textAlign: TextAlign.center,
          ),
    /*      0.090.sh.verticalSpace,
          CustomDrawerButton(
            title: AppStrings.bookingHistory,
            iconSvg: AppAssets.svg.bookingHistory,
            onTap: () {
              mainHomeKey.currentState!.closeDrawer();
              Navigator.pushNamed(context, RouteName.myBookings);
            },
          ),
          0.026.sh.verticalSpace,
          CustomDrawerButton(
            title: AppStrings.notifications,
            iconSvg: AppAssets.svg.notificationS,
            onTap: () {
              mainHomeKey.currentState!.closeDrawer();
              Navigator.pushNamed(context, RouteName.notification);
            },
          ),
          0.026.sh.verticalSpace,
          CustomDrawerButton(
            title: AppStrings.settings,
            iconSvg: AppAssets.svg.settings,
            onTap: () {
            mainHomeKey.currentState!.closeDrawer();
              Navigator.pushNamed(context, RouteName.settings);
            },
          ),
          0.026.sh.verticalSpace,
          CustomDrawerButton(
            title: AppStrings.subscriptions,
            iconSvg: AppAssets.svg.subscriptions,
            onTap: () {
             mainHomeKey.currentState!.closeDrawer();
              Navigator.pushNamed(context, RouteName.mySubscription);
            },
          ),
          0.026.sh.verticalSpace,
          CustomDrawerButton(
            title: AppStrings.helpNFeedback,
            iconSvg: AppAssets.svg.helpNfeedback,
            onTap: () {
              mainHomeKey.currentState!.closeDrawer();
              Navigator.pushNamed(context, RouteName.feedback);
            },
          ),
          0.063.sh.verticalSpace,
          CustomDrawerButton(
            onTap: () => CustomDialog.logoutDialog(context),
            title: AppStrings.logout,
            // iconSvg: AppAssets.svg.logOut,
            bgColor: colors.secondary,
            padding: EdgeInsets.symmetric(vertical: 19.h, horizontal: 40.w),
          ),
    */    ],
      ),
    );
  }
}
