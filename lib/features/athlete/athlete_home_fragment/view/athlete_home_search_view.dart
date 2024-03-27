import 'package:highlight/resources/basic_export.dart';

class AthleteHomeSearchView extends ConsumerWidget {
  AthleteHomeSearchView({super.key});

  final List<String> tabs = [
    'All',
    'Posts',
    'Business',
    'Lorem',
    'Compensation',
    'Amount',
  ];

  ValueNotifier<String> currentTab = ValueNotifier('All');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.search,
        titleColor: context.primary,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 0.032.sh,
        ),
        child: Column(
          children: [
            CustomTiles.searchTile(
              context,
              onFilterTap: CustomBottomSheet.filterSheetforAthlete(
                context,
              ),
            ),
            10.h.verticalSpace,
            tabBar(context),
            15.h.verticalSpace,
            searchResultUi(context),
          ],
        ),
      ),
    );
  }

  Widget tabBar(BuildContext context) {
    return SizedBox(
      height: 64.h,
      child: ListView.separated(
        padding: EdgeInsets.only(
          top: 10.h,
          bottom: 15,
          right: 0.055.sw,
          left: 0.055.sw,
        ),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => ValueListenableBuilder(
            valueListenable: currentTab,
            builder: (_, v, c) {
              return InkWell(
                onTap: () => currentTab.value = tabs[i],
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7.r),
                      color:
                          tabs[i] == v ? context.secondary : context.onPrimary,
                      border: Border.all(
                        color: tabs[i] == v
                            ? context.onInverseSurface.withOpacity(0.2)
                            : context.outline,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: context.surface.withOpacity(0.1),
                          offset: const Offset(0, 4),
                          blurRadius: 20,
                        ),
                      ]),
                  child: Center(
                    child: Text(
                      tabs[i],
                      style: context.titleMedium?.copyWith(
                        color:
                            tabs[i] == v ? context.onPrimary : context.outline,
                      ),
                    ),
                  ),
                ),
              );
            }),
        separatorBuilder: (_, i) => 12.w.horizontalSpace,
        itemCount: tabs.length,
      ),
    );
  }

  Widget searchResultUi(BuildContext context) {
    return Expanded(
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 0.055.sw,
        ),
        children: [
          ...List.generate(
            3,
            (i) => Column(
              children: [
                CustomCard.businessProfileSuggestion(context),
                16.h.verticalSpace,
              ],
            ),
          ),
          ...List.generate(
            3,
            (i) => Column(
              children: [
                CustomCard.postJob(context, id: '$i'),
                16.h.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }


}
