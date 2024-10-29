// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables

import 'package:highlight/resources/basic_export.dart';

import '../provider/athlete_search_business_provider.dart';

class BusinessProfileView extends ConsumerStatefulWidget {
  final bussinessinfo;
  BusinessProfileView({super.key, this.bussinessinfo});

  @override
  ConsumerState<BusinessProfileView> createState() =>
      _BusinessProfileViewState();
}

class _BusinessProfileViewState extends ConsumerState<BusinessProfileView> {
  @override
  void initState() {
    print('Business Info ${widget.bussinessinfo}');
    Future.microtask(() {
      ref
          .read(athleteSearchBusinessProvider.notifier)
          .getSpecificBusinessJobs(widget.bussinessinfo['id']);
    });

    super.initState();
  }

  final List<String> tabs = [
    "Jobs",
    "About",
  ];

  ValueNotifier<int> currentTabIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final getAllBusinessJob = ref.watch(athleteSearchBusinessProvider);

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
            child: CustomCard.businessProfileSuggestion(context,
                bussinessinfo: widget.bussinessinfo),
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
          // Padding(
          //   padding: const EdgeInsets.only(top: 150),
          //   child: CircularProgressIndicator(),
          // )
          getAllBusinessJob.loading
              ? Center(child: Utils.spinkit)
              : Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 10.h,
                      horizontal: 0.055.sw,
                    ),
                    child: ValueListenableBuilder(
                      valueListenable: currentTabIndex,
                      builder: (_, v, c) {
                        return v == 0
                            ? jobTabUI(
                                context, getAllBusinessJob.specificBusinessJobs)
                            : aboutTabUI(
                                context,
                              );
                      },
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget jobTabUI(BuildContext context, jobData) {
    return ListView.separated(
      itemBuilder: (_, i) => CustomCard.postJob(context,
          id: '$i', routeToBusiness: false, jobData: jobData[i]),
      separatorBuilder: (_, i) => G.divider(context, h: 40.h),
      itemCount: jobData.length,
    );
  }

  Widget aboutTabUI(
    BuildContext context,
  ) {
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
              value:
                  '${widget.bussinessinfo['BusinessInfo']['organizationName']}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.selectIndustryType,
              value: '${widget.bussinessinfo['BusinessInfo']['industryType']}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.founded,
              value: '${widget.bussinessinfo['BusinessInfo']['founded']}',
            ),
            // 20.h.verticalSpace,
            // ...aboutDetailColumn(
            //   context,
            //   label: AppStrings.overview,
            //   value: AppStrings.dummyContent,
            // ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.phoneNum,
              value: '${widget.bussinessinfo['phoneNumber']}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.emailAddress,
              value: '${widget.bussinessinfo['email']}',
            ),
            // 20.h.verticalSpace,
            // aboutDetailRow(
            //   context,
            //   label: AppStrings.website,
            //   value: 'www.domain.com',
            // ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.zoomId,
              value: '${widget.bussinessinfo['BusinessInfo']['zoomId'] ?? ''}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: AppStrings.address,
              value: '${widget.bussinessinfo['address']}',
            ),
            20.h.verticalSpace,
            aboutDetailRow(
              context,
              label: 'University',
              value:
                  '${widget.bussinessinfo['BusinessInfo']['University']['name'] ?? 'None'}',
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
