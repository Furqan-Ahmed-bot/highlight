// ignore_for_file: unnecessary_string_interpolations, must_be_immutable, unused_local_variable

import 'package:highlight/resources/basic_export.dart';

import '../../business_create_job_fragment/provider/business_job_provider.dart';
import '../../business_profile/provider/business_profile_provider.dart';

class BusinessMyProfileView extends ConsumerWidget {
  BusinessMyProfileView({super.key});

  final List<String> tabs = [
    "Jobs",
    "About",
  ];
  ValueNotifier<int> currentTabIndex = ValueNotifier(0);

  ValueNotifier<int> aboutTabIndex = ValueNotifier(0);
  final List<String> aboutOption = [
    "Business Info",
    "Personal Info",
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(businessJobProvider.notifier);
    //final jobsProvider = ref.watch(businessJobProvider);
    // final jobsalertProvider = ref.watch(businessJobProvider);
    final jobsProvider = ref.watch(jobsFutureProvider);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.myBusinessProfile,
      ),
      body: Column(
        children: [
          20.h.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 0.055.sw,
            ),
            child: mainDetailCard(context),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 0.055.sw,
            ),
            child: ValueListenableBuilder(
              valueListenable: currentTabIndex,
              builder: (_, v, c) {
                return CustomTabBar.tabBar(
                  context,
                  options: tabs,
                  currentIndex: v,
                  onChanged: (i) => currentTabIndex.value = i,
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 10.h,
                horizontal: 0.055.sw,
              ),
              child: ValueListenableBuilder(
                valueListenable: currentTabIndex,
                builder: (_, v, c) {
                  return v == 0
                      ? jobsProvider.when(
                          data: (data) => jobTabUI(context, data),
                          error: (error, stackTrace) => Center(
                            child: Text(
                              error.toString(),
                            ),
                          ),
                          loading: () => Center(
                            child: Utils.spinkitCircle(
                              size: 50,
                            ),
                          ),
                        )
                      : aboutTabUI(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget mainDetailCard(
    BuildContext context, {
    bool premium = true,
  }) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(businessProfileProvider).user;
      return Container(
        width: 382.w,
        decoration: G.cardDecoration1(context),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomImages.userAvatar(
                  context,
                  height: 72.h,
                  width: 72.w,
                  borderLinearWidth: 4,
                  borderWhiteWidth: 2,
                ),
                15.w.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${user?.fullName}',
                      style: context.labelLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      'Business Type',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                      ),
                    ),
                    3.h.verticalSpace,
                    Text(
                      '${user?.address}',
                      style: context.bodySmall.copyWith(
                        color: context.outline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
                onTap: () {
                  CustomDialog.buyPremiumConfirmation(context, onCancel: () {
                    Navigator.pop(context);
                  }, onConfirm: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      RouteName.businessBuyPremiumView,
                    );
                  });
                },
                child: Image.asset(AppAssets.images.premiumBW))
          ],
        ),
      );
    });
  }

  Widget jobTabUI(BuildContext context, data) {
    return ListView.separated(
      itemBuilder: (_, i) =>
          CustomCard.businessMyJob(context, id: '$i', data: data['All'][0]),
      separatorBuilder: (_, i) => G.divider(context, h: 40.h),
      itemCount: data['All'].length,
    );
  }

  Widget aboutTabUI(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: aboutTabIndex,
        builder: (_, i, c) {
          return Column(
            children: [
              15.h.verticalSpace,
              Row(
                children: List.generate(
                  aboutOption.length,
                  (index) => Expanded(
                    child: InkWell(
                      onTap: () => aboutTabIndex.value = index,
                      child: Column(
                        children: [
                          Text(
                            aboutOption[index],
                            style: context.titleMedium
                                .copyWith(fontWeight: FontWeight.w700),
                          ),
                          Divider(
                            color:
                                i == index ? context.primary : context.outline,
                            thickness: 6.h,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              25.h.verticalSpace,
              Expanded(
                child: i == 0 ? businessInfo(context) : personalInfo(context),
              )
            ],
          );
        });
  }

  Widget businessInfo(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(businessProfileProvider).user;
      return Container(
        padding: 20.h.allPad(),
        decoration: G.cardDecoration1(context),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SvgPicture.asset(AppAssets.svg.editOrange),
                6.w.horizontalSpace,
                InkWell(
                  onTap: () => Navigator.pushNamed(
                    context,
                    RouteName.editBusinessInfoView,
                  ),
                  child: Text(
                    "Edit Info",
                    style: context.bodySmall.copyWith(
                      color: context.secondary,
                      decoration: TextDecoration.underline,
                      decorationColor: context.secondary,
                    ),
                  ),
                )
              ],
            ),
            28.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.organizationName,
              value: '${user!.businessInfo!.organizationName}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.selectIndustryType,
              value: '${user.businessInfo!.industryType}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.founded,
              value: '${user.businessInfo!.founded}',
            ),
            20.h.verticalSpace,
            ...aboutDetailColumn(
              context,
              label: AppStrings.overview,
              value: '${user.businessInfo!.overview}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.phoneNum,
              value: '${user.businessInfo!.phoneNumber}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.emailAddress,
              value: '${user.businessInfo!.email}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(context,
                label: AppStrings.website,
                value: '${user.businessInfo!.website}'),
            20.h.verticalSpace,
            aboutDetailRow(context,
                label: "University",
                value: '${user.businessInfo!.university?.name ?? 'None'}'),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.zoomId,
              value: '${user!.businessInfo!.zoomId ?? 'None'}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(context,
                label: AppStrings.address,
                value: '${user!.businessInfo!.address ?? 'None'}'),
          ],
        ),
      );
    });
  }

  Widget personalInfo(BuildContext context) {
    return Consumer(builder: (context, WidgetRef ref, child) {
      final user = ref.watch(businessProfileProvider).user;
      return Container(
        padding: 20.0.allPad(),
        decoration: G.cardDecoration1(context),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImages.userAvatar(
                  context,
                  height: 105.h,
                  width: 105.w,
                  borderLinearWidth: 5,
                  borderWhiteWidth: 4,
                ),
                Row(
                  children: [
                    SvgPicture.asset(AppAssets.svg.editOrange),
                    6.w.horizontalSpace,
                    InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteName.editPersonalInfoView,
                      ),
                      child: Text(
                        "Edit Info",
                        style: context.bodySmall.copyWith(
                          color: context.secondary,
                          decoration: TextDecoration.underline,
                          decorationColor: context.secondary,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            28.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.name,
              value: '${user!.fullName}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.age,
              value: '${user!.age}',
            ),
            // 20.h.verticalSpace,
            // aboutDetailRow(
            //   context,
            //   label: AppStrings.gender,
            //   value: 'Male',
            // ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.phoneNum,
              value: '${user!.phoneNumber}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.emailAddress,
              value: '${user.email}',
            ),

            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.address,
              value: '${user.address}',
            ),
          ],
        ),
      );
    });
  }

  Widget aboutDetailRow(BuildContext context, {required String label, value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: context.titleMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 240.w),
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: context.titleMedium.copyWith(
              color: context.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(BuildContext context,
      {required String label, value}) {
    return [
      Text(
        '$label:',
        style: context.titleMedium.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: context.titleMedium.copyWith(
          color: context.outline,
        ),
      ),
    ];
  }
}
