import 'dart:io';

import 'package:highlight/features/athlete/home/provider/user_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class MainHomeDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const MainHomeDrawer({super.key, required this.mainHomeKey});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    final homeFragments = AppConfig.userType == UserType.athlete
        ? athletehomeFragments
        : businesshomeFragments;

    return SafeArea(
      child: Drawer(
        backgroundColor: colors.onPrimary,
        elevation: 0.0,
        width: 360.w,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(60.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () => mainHomeKey.currentState?.closeDrawer(),
                child: Container(
                  height: 50.h,
                  width: 50.w,
                  decoration: BoxDecoration(
                      color: colors.onPrimary,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20.r),
                        bottomLeft: Radius.circular(20.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colors.tertiary.withOpacity(0.1),
                          offset: const Offset(-2, 2),
                          blurRadius: 15,
                        )
                      ]),
                  child: Icon(
                    Icons.close,
                    size: 35.sp,
                    color: const Color(0XFF002461),
                  ),
                ),
              ),
            ),
            0.021.sh.verticalSpace,
            Consumer(builder: (_, ref, v) {
              return Center(
                child: InkWell(
                    onTap: () {
                      mainHomeKey.currentState!.closeDrawer();
                      ref.read(mainHomeProvider.notifier).setIndex(4);
                    },
                    child: CustomImages.userAvatar(
                      context,
                      height: 100.h,
                      width: 100.w,
                      borderLinearWidth: 5,
                      borderWhiteWidth: 3,
                    )),
              );
            }),
            0.016.sh.verticalSpace,
            Text(
              "John Smith",
              style: textStyles.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            0.006.sh.verticalSpace,
            Text(
              "john.smith@domain.com",
              style: textStyles.bodySmall?.copyWith(
                color: colors.surfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            60.h.verticalSpace,
            Expanded(
                child: Column(
              children: [
                Consumer(builder: (_, ref, c) {
                  return CustomDrawerButton(
                    title: AppStrings.home,
                    iconSvg: AppAssets.svg.homeBlue,
                    onTap: () {
                      mainHomeKey.currentState!.closeDrawer();
                      ref.read(mainHomeProvider.notifier).setIndex(0);
                    },
                  );
                }),
                Consumer(builder: (_, ref, c) {
                  return CustomDrawerButton(
                    title: AppStrings.myProfile,
                    iconSvg: AppAssets.svg.profileBlue,
                    onTap: () {
                      mainHomeKey.currentState!.closeDrawer();
                      ref.read(mainHomeProvider.notifier).setIndex(4);
                    },
                  );
                }),
                CustomDrawerButton(
                  iconPadding: 2,
                  title: AppStrings.jobs,
                  iconSvg: AppAssets.svg.jobBlue,
                  onTap: () {
                    mainHomeKey.currentState?.closeDrawer();
                    Navigator.pushNamed(
                      context,
                      RouteName.athleteJobs,
                    );
                  },
                ),
                CustomDrawerButton(
                  iconPadding: 2,
                  title: AppStrings.business,
                  iconSvg: AppAssets.svg.jobBlue,
                  onTap: () {
                    mainHomeKey.currentState?.closeDrawer();
                    Navigator.pushNamed(
                      context,
                      RouteName.athleteSearchBusiness,
                    );
                  },
                ),
                CustomDrawerButton(
                  iconPadding: 2,
                  title: AppStrings.myWallet,
                  iconSvg: AppAssets.svg.walletBlue,
                  onTap: () {
                    mainHomeKey.currentState?.closeDrawer();
                    Navigator.pushNamed(context, RouteName.athleteMyWallet);
                  },
                ),
                CustomDrawerButton(
                  title: AppStrings.helpNFeedback,
                  iconSvg: AppAssets.svg.reportBlue,
                  onTap: () {
                    mainHomeKey.currentState?.closeDrawer();
                    Navigator.pushNamed(context, RouteName.helpAndFeedback);
                  },
                ),
                CustomDrawerButton(
                  onTap: () {
                    mainHomeKey.currentState?.closeDrawer();
                    Navigator.pushNamed(context, RouteName.settings);
                  },
                  title: AppStrings.settings,
                  iconSvg: AppAssets.svg.settingBlue,
                ),
              ],
            )),
            30.h.verticalSpace,
            CustomDrawerButton(
              onTap: () => CustomDialog.logoutDialog(context),
              title: AppStrings.logout,
              iconSvg: AppAssets.svg.logOut,
              bgColor: colors.primary,
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 48.w),
            ),
            34.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}
