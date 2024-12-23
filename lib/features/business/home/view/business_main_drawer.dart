import 'package:highlight/features/business/business_profile/provider/business_profile_provider.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../../others/provider/notification_provider.dart';

class BusinessHomeDrawer extends ConsumerWidget {
  final GlobalKey<ScaffoldState> mainHomeKey;
  const BusinessHomeDrawer({super.key, required this.mainHomeKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationCount = ref.watch(notificationProvider).notificationcount;
    G.Log(notificationCount);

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
            Consumer(
              builder: (_, ref, v) {
                final user = ref.watch(businessProfileProvider).user;
                return Column(
                  children: [
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: ClipOval(
                        child: Image.network(
                          user?.profilePicture ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Center(
                    //   child: CustomImages.userAvatar(
                    //     context,
                    //     height: 100.h,
                    //     width: 100.w,
                    //     borderLinearWidth: 5,
                    //     borderWhiteWidth: 3,
                    //   ),
                    // ),
                    0.016.sh.verticalSpace,
                    Text(
                      user?.fullName ?? '',
                      // "John Smith",
                      style: context.labelLarge.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    0.006.sh.verticalSpace,
                    Text(
                      user?.email ?? '',
                      style: context.bodySmall.copyWith(
                        color: context.surfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
            60.h.verticalSpace,
            Expanded(
              child: Column(
                children: [
                  Consumer(
                    builder: (_, ref, c) {
                      return CustomDrawerButton(
                        title: AppStrings.home,
                        iconSvg: AppAssets.svg.homeBlue,
                        onTap: () {
                          mainHomeKey.currentState!.closeDrawer();
                          ref.read(businessMainHomeProvider.notifier).setIndex(0);
                        },
                      );
                    },
                  ),
                  // CustomDrawerButton(
                  //   iconPadding: 2,
                  //   title: AppStrings.draftJobs,
                  //   iconSvg: AppAssets.svg.savedBlueFilled,
                  //   onTap: () {
                  //     mainHomeKey.currentState?.closeDrawer();
                  //     Navigator.pushNamed(
                  //       context,
                  //       RouteName.businessDraftJobs,
                  //     );
                  //   },
                  // ),
                  CustomDrawerButton(
                    iconPadding: 2,
                    title: AppStrings.jobs,
                    iconSvg: AppAssets.svg.jobBlue,
                    onTap: () {
                      mainHomeKey.currentState?.closeDrawer();
                      Navigator.pushNamed(
                        context,
                        RouteName.businessJobs,
                      );
                    },
                  ),
                  Consumer(
                    builder: (_, ref, c) {
                      return CustomDrawerButton(
                        title: AppStrings.myProfile,
                        iconSvg: AppAssets.svg.profileBlue,
                        onTap: () {
                          mainHomeKey.currentState!.closeDrawer();
                          Navigator.pushNamed(context, RouteName.businessMyProfle);
                        },
                      );
                    },
                  ),
                  // CustomDrawerButton(
                  //   iconPadding: 2,
                  //   title: AppStrings.paymentMethods,
                  //   iconSvg: AppAssets.svg.paymentBlue,
                  //   onTap: () {
                  //     mainHomeKey.currentState?.closeDrawer();
                  //     Navigator.pushNamed(
                  //       context,
                  //       RouteName.businessSelectPayment,
                  //     );
                  //   },
                  // ),
                  CustomDrawerButton(
                    iconPadding: 2,
                    title: AppStrings.myWallet,
                    iconSvg: AppAssets.svg.walletBlue,
                    onTap: () {
                      mainHomeKey.currentState?.closeDrawer();
                      Navigator.pushNamed(context, RouteName.businessWallet);
                    },
                  ),
                  CustomDrawerButton(
                    iconPadding: 2,
                    title: AppStrings.mySubscription,
                    iconSvg: AppAssets.svg.subscriptionBlue,
                    onTap: () {
                      mainHomeKey.currentState?.closeDrawer();
                      Navigator.pushNamed(context, RouteName.businessMySubscription);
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
                      Navigator.pushNamed(context, RouteName.businessSettings);
                    },
                    title: AppStrings.settings,
                    iconSvg: AppAssets.svg.settingBlue,
                  ),
                ],
              ),
            ),
            20.h.verticalSpace,
            CustomDrawerButton(
              onTap: () => CustomDialog.logoutDialog(context),
              title: AppStrings.logout,
              iconSvg: AppAssets.svg.logOut,
              bgColor: context.primary,
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 48.w),
            ),
            80.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}
