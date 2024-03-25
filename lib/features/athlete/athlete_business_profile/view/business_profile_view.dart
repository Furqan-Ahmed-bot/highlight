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
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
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

  Widget jobTabUI(context) {
    return ListView.separated(
      itemBuilder: (_, i) => CustomCard.postJob(context, id: '$i'),
      separatorBuilder: (_, i) => G.divider(context, h: 40.h),
      itemCount: 5,
    );
  }

  Widget aboutTabUI(context) {
    final colors = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
        decoration: G.cardDecoration1(colors),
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

  Widget aboutDetailRow(context, {required String label, value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: textStyles.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        12.w.horizontalSpace,
        ConstrainedBox(
          constraints: BoxConstraints(minWidth: 39.w, maxWidth: 256.w),
          child: Text(
            value,
            style: textStyles.titleMedium?.copyWith(
              color: colors.outline,
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> aboutDetailColumn(context, {required String label, value}) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    return [
      Text(
        '$label:',
        style: textStyles.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      10.h.horizontalSpace,
      Text(
        value,
        style: textStyles.titleMedium?.copyWith(
          color: colors.outline,
        ),
      ),
    ];
  }

}
