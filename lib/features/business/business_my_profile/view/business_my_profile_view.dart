import 'package:highlight/resources/basic_export.dart';

class BusinessMyProfileView extends StatelessWidget {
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
  Widget build(BuildContext context) {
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
                  return v == 0 ? jobTabUI(context) : aboutTabUI(context);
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
                    'Business ABC',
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
                    '23, Male, New York, USA',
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
  }

  Widget jobTabUI(BuildContext context) {
    return ListView.separated(
      itemBuilder: (_, i) => CustomCard.businessMyJob(context, id: '$i'),
      separatorBuilder: (_, i) => G.divider(context, h: 40.h),
      itemCount: 5,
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
            value: 'School Name ABC',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.selectIndustryType,
            value: 'IT Services',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.founded,
            value: '2005',
          ),
          20.h.verticalSpace,
          ...aboutDetailColumn(
            context,
            label: AppStrings.overview,
            value: AppStrings.dummyContent,
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.phoneNum,
            value: '+1 234 567890',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.emailAddress,
            value: AppStrings.dumEmail,
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.website,
            value: 'www.domain.com',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.zoomId,
            value: '000-000-0000',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.address,
            value: '4451 Henry Ford Avenue New York, NY, United State',
          ),
        ],
      ),
    );
  }

  Widget personalInfo(BuildContext context) {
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
            value: 'William Roy',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.age,
            value: '41 years old',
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
            value: '+1 234 567890',
          ),
          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.emailAddress,
            value: AppStrings.dumEmail,
          ),

          20.h.verticalSpace,
          aboutDetailRow(
            context,
            label: AppStrings.address,
            value: '4451 Henry Ford Avenue New York, NY, United State',
          ),
        ],
      ),
    );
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
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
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
