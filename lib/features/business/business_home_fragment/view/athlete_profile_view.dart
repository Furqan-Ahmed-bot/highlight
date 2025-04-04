// ignore_for_file: unused_local_variable, prefer_if_null_operators

import 'package:highlight/features/athlete/chat/provider/chat_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../business_profile/provider/business_profile_provider.dart';
import '../provder/business_home_provider.dart';

class AthleteProfileView extends ConsumerStatefulWidget {
  final athleteid;
  const AthleteProfileView({super.key, this.athleteid});

  @override
  ConsumerState<AthleteProfileView> createState() => _AthleteProfileViewState();
}

class _AthleteProfileViewState extends ConsumerState<AthleteProfileView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(businessHomeProvider.notifier).getSingleAthleteData(widget.athleteid);
    });
  }

  @override
  Widget build(BuildContext context) {
    print('wdad ${widget.athleteid}');
    final getSingleAthleteData = ref.watch(businessHomeProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.userProfile,
        action: IconButton(
          onPressed: () => userProfileOptionsSheet(context, widget.athleteid),
          icon: Icon(
            Icons.more_vert,
            color: context.tertiary,
          ),
        ),
      ),
      body: getSingleAthleteData.loading
          ? Utils.spinkit
          : ListView(
              padding: EdgeInsets.symmetric(
                horizontal: 0.055.sw,
                vertical: 30.h,
              ),
              children: [
                mainDetailBox(context, getSingleAthleteData.singleAthelete),
                20.h.verticalSpace,
                secondaryDetailBox(context, getSingleAthleteData.singleAthelete),
                20.h.verticalSpace,
                Text(
                  AppStrings.photosVideos,
                  style: context.labelLarge.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                16.h.verticalSpace,
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, crossAxisSpacing: 15, mainAxisSpacing: 15, mainAxisExtent: 117),
                  itemCount: getSingleAthleteData.singleAthelete['UserGallery'].length,
                  itemBuilder: (_, i) {
                    return Container(
                      height: 117.h,
                      width: 117.w,
                      decoration: BoxDecoration(
                        color: context.primary,
                        borderRadius: BorderRadius.circular(7.r),
                        image: DecorationImage(
                          image: NetworkImage(getSingleAthleteData.singleAthelete['UserGallery'][i]['path']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }

  static dynamic jobDoneDialog(
    BuildContext context, {
    String subTitle = '',
    String buttonText = '',
    VoidCallback? onTap,
    double? buttonRadius,
  }) {
    return showDialog(
      context: context,
      builder: (context) => Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 382.w,
              padding: EdgeInsets.symmetric(vertical: 30.h),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), color: context.onPrimary, boxShadow: [
                BoxShadow(
                  color: context.onPrimary.withOpacity(0.2),
                  blurRadius: 25,
                )
              ]),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppAssets.svg.walletOrange,
                    height: 104.h,
                    width: 104.w,
                  ),
                  24.h.verticalSpace,
                  Text(
                    AppStrings.jobDone,
                    style: context.headlineLarge.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  12.h.verticalSpace,
                  Text(
                    'Payment has been deducted from\nyour wallet',
                    style: context.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  24.h.verticalSpace,
                  CustomTextButton(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    text: AppStrings.okay,
                    bgColor: context.primary,
                    fixedSize: Size(181.w, 44.h),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainDetailBox(BuildContext context, data) {
    List<dynamic> achievements = data['UserAthleticAchievements'];

    int totalMedalCount = achievements.fold(0, (previousValue, element) {
      return previousValue + (element['medalCount'] as int? ?? 0);
    });

    return Consumer(builder: (context, WidgetRef ref, child) {
      final chatProvider = ref.watch(chatsProvider.notifier);
      final user = ref.watch(businessProfileProvider).user;

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: G.cardDecoration1(context),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: ClipOval(
                        child: Image(
                          image: NetworkImage(
                            data['profilePicture'].toString(),
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    15.w.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${data['fullName']}',
                          style: context.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        7.h.verticalSpace,
                        Text(
                          'Athletics',
                          style: context.bodySmall?.copyWith(
                            color: context.secondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        7.h.verticalSpace,
                        Container(
                          width: 0.52.sw,
                          child: Text(
                            '${data['address']}',
                            style: context.bodySmall?.copyWith(
                              color: context.outline,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    if (data['AthleteInfo']['University'] != null) {
                      if (user!.userMetrics!.plan.directMessaging == 'SAME_UNIVERSITY' &&
                          data['AthleteInfo']['University']['name'] == user.businessInfo!.university?.name) {
                        chatProvider.createChatRoom(data['id'], context, name: data['fullName']);
                      } else if (user.userMetrics!.plan.directMessaging == 'EVERYONE') {
                        chatProvider.createChatRoom(data['id'], context, name: data['fullName']);
                      } else {
                        CustomDialog.premiumSubscriptionAlert(
                          context,
                          onCancel: () => Navigator.pop(context),
                          onConfirm: () => CustomDialog.buyPremiumConfirmation(
                            context,
                            onCancel: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            onConfirm: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                context,
                                RouteName.businessMySubscription,
                              );
                            },
                          ),
                        );
                      }
                    } else {
                      chatProvider.createChatRoom(data['id'], context, name: data['fullName']);
                    }
                  },
                  child: SvgPicture.asset(
                    AppAssets.svg.chatBlue,
                  ),
                ),
              ],
            ),
            G.divider(context, h: 38.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                detailCountBox(
                  context,
                  AppAssets.svg.footBall,
                  "${data['AthleteInfo']['Sport']['name']}",
                ),
                SizedBox(
                  height: 46.h,
                  child: VerticalDivider(
                    thickness: 1,
                    width: 78.w,
                    color: context.outline,
                  ),
                ),
                detailCountBox(
                  context,
                  AppAssets.svg.medal,
                  '${totalMedalCount}',
                ),
                SizedBox(
                  height: 46.h,
                  child: VerticalDivider(
                    thickness: 1,
                    width: 78.w,
                    color: context.outline,
                  ),
                ),
                detailCountBox(
                  context,
                  '${data['averageReceivedRating'] == null ? 0 : data['averageReceivedRating']}',
                  AppStrings.rating,
                ),
              ],
            )
          ],
        ),
      );
    });
  }

  Widget secondaryDetailBox(BuildContext context, data) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      decoration: G.cardDecoration1(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // aboutDetailRow(
          //   context,
          //   label: AppStrings.school,
          //   value:
          //       '${data.isNotEmpty ? data['AthleteInfo']['schoolName'] : ''}',
          // ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.age,
            value: '${data['age']}',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: 'Experience',
            value: '${data.isNotEmpty ? data['AthleteInfo']['experience'] : ''}',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.sport,
            value: '${data['AthleteInfo']['Sport']['name']}',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.zoomId,
            value: '${data['zoomId']}',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.position,
            value: '${data.isNotEmpty ? data['AthleteInfo']['position'] : ''}',
          ),
          24.h.verticalSpace,
          aboutDetailRow(
            context,
            label: 'University',
            value: '${data['AthleteInfo']['University']['name'] ?? 'None'}',
          ),
          24.h.verticalSpace,
          socialMediaBar(context, data),
          24.h.verticalSpace,
          ...aboutDetailColumn(
            context,
            label: AppStrings.biography,
            value: '${data['AthleteInfo']['bio']}',
          ),
        ],
      ),
    );
  }

  Widget detailCountBox(BuildContext context, String icon, label) {
    return Column(
      children: [
        SizedBox(
          // height: 24,
          child: label == AppStrings.rating
              ? Text(
                  icon,
                  style: context.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                )
              : SvgPicture.asset(
                  icon,
                  height: 24,
                  width: 24,
                ),
        ),
        7.5.h.verticalSpace,
        Text(
          label,
          style: context.labelSmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget socialMediaBar(BuildContext context, data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social Media Followers:',
          style: context.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        // 12.w.horizontalSpace,
        // SvgPicture.asset(AppAssets.svg.facbookIcon),
        // 7.w.horizontalSpace,
        // Text(
        //   '2.3k',
        //   style: context.titleMedium?.copyWith(
        //     color: context.outline,
        //   ),
        // ),
        12.w.horizontalSpace,
        SvgPicture.asset(AppAssets.svg.instagramIcon),
        7.w.horizontalSpace,
        Text(
          '${data['AthleteInfo']['instagramFollowersCount'] == null ? '0' : data['AthleteInfo']['instagramFollowersCount']}',
          style: context.titleMedium?.copyWith(
            color: context.outline,
          ),
        ),
      ],
    );
  }

  Widget aboutDetailRow(BuildContext context, {required String label, value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: context.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: context.titleMedium?.copyWith(
              color: context.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(BuildContext context, {required String label, value}) {
    return [
      Text(
        '$label:',
        style: context.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: context.titleMedium?.copyWith(
          color: context.outline,
        ),
      ),
    ];
  }

  dynamic userProfileOptionsSheet(BuildContext context, athleteId) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 1.sw,
          height: 150.h,
          decoration: BoxDecoration(
            color: context.onPrimary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(15.r),
            ),
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 53.h,
                    width: 63.w,
                    decoration: BoxDecoration(
                        color: context.onPrimary,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15.r),
                          bottomLeft: Radius.circular(30.r),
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
                      size: 30.sp,
                      color: const Color(0XFF002461),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    19.h.verticalSpace,
                    InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteName.reportJob,
                        arguments: MyArguments(
                          data: athleteId,
                        ),
                      ),
                      child: Row(
                        children: [
                          15.w.horizontalSpace,
                          SvgPicture.asset(AppAssets.svg.report),
                          28.w.horizontalSpace,
                          Text(
                            AppStrings.reportProfile,
                            style: context.titleLarge.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    19.h.verticalSpace,
                    const Divider(
                      color: Color(0XFF9BA8BB),
                    ),
                    // 16.h.verticalSpace,
                    // Row(
                    //   children: [
                    //     15.w.horizontalSpace,
                    //     SvgPicture.asset(AppAssets.svg.copy),
                    //     28.w.horizontalSpace,
                    //     Text(
                    //       AppStrings.copyLink,
                    //       style: context.titleLarge?.copyWith(
                    //         fontWeight: FontWeight.w400,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
