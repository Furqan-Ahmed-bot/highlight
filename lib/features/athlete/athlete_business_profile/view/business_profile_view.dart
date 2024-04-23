import 'package:highlight/resources/basic_export.dart';

class BusinessProfileView extends StatelessWidget {
  BusinessProfileView({super.key});

  final List<String> tabs = [
    "Jobs",
    "About",
  ];
  ValueNotifier<int> currentTabIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.businessProfile,
      ),
      body: Column(
        children: [
          20.h.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 0.055.sw,
            ),
            child: CustomCard.businessProfileSuggestion(context),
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

  Widget jobTabUI(BuildContext context) {
    return ListView.separated(
      itemBuilder: (_, i) => CustomCard.postJob(
        context,
        id: '$i',
        routeToBusiness: false,
      ),
      separatorBuilder: (_, i) => G.divider(context, h: 40.h),
      itemCount: 5,
    );
  }

  Widget aboutTabUI(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
        decoration: G.cardDecoration1(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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

  List<Widget> aboutDetailColumn(BuildContext context,
      {required String label, value}) {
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
}
