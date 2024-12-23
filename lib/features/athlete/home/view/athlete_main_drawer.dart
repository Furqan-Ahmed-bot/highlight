// ignore_for_file: unused_local_variable, unnecessary_string_interpolations

import 'package:highlight/features/athlete/home/provider/athlete_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../auth/provider/auth_provider.dart';
import '../../athlete_create_profile/provider/athlete_create_profile_provider.dart';

class AthleteHomeDrawer extends ConsumerWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const AthleteHomeDrawer({super.key, required this.mainHomeKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.read(authStateProvider.notifier);
    final user = ref.watch(athleteCreateProfileProvider).atheletedata;
    return SafeArea(
      child: Drawer(
        backgroundColor: context.onPrimary,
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
                      color: context.onPrimary,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20.r),
                        bottomLeft: Radius.circular(20.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: context.tertiary.withOpacity(0.1),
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
                    ref.read(athleteMainHomeProvider.notifier).setIndex(4);
                  },
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: ClipOval(
                      child: Image.network(
                        user?.profilePicture ?? '',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            }),
            0.016.sh.verticalSpace,
            Text(
              "${user!.fullName}",
              style: context.labelLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            0.006.sh.verticalSpace,
            Text(
              "${user.email}",
              style: context.bodySmall.copyWith(
                color: context.surfaceVariant,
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
                      ref.read(athleteMainHomeProvider.notifier).setIndex(0);
                    },
                  );
                }),
                Consumer(builder: (_, ref, c) {
                  return CustomDrawerButton(
                    title: AppStrings.myProfile,
                    iconSvg: AppAssets.svg.profileBlue,
                    onTap: () {
                      mainHomeKey.currentState!.closeDrawer();
                      ref.read(athleteMainHomeProvider.notifier).setIndex(4);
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
                  title: AppStrings.businesses,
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
                    authController.getBusinessProfile(isProfileUpdated: false);
                    print('stripe verified ${user.isStripeVerified}');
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
                    Navigator.pushNamed(context, RouteName.athleteSettings);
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
              bgColor: context.primary,
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 48.w),
            ),
            34.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}
