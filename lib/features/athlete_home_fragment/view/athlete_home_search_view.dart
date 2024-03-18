import 'package:highlight/resources/basic_export.dart';
import 'package:highlight/resources/widgets/bottom_sheet.dart';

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
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.search,
        titleColor: colors.primary,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 0.032.sh,
        ),
        child: Column(
          children: [
            searchBox(context),
            10.h.verticalSpace,
            tabBar(context),
            15.h.verticalSpace,
            searchResultUi(context),
          ],
        ),
      ),
    );
  }

  Widget searchBox(context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 0.055.sw,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 44.h,
            width: 328.w,
            child: SearchFilterField(hint: AppStrings.searchHint),
          ),
          InkWell(
            onTap: () => CustomBottomSheet.filterSheet(context),
            child: Container(
              height: 44.h,
              width: 44.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7.r),
                border: Border.all(
                  color: colors.primary.withOpacity(0.1),
                ),
                color: colors.onPrimary,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 18,
                    offset: const Offset(0, 12),
                    color: colors.shadow.withOpacity(
                      0.16,
                    ),
                  )
                ],
              ),
              child: SvgPicture.asset(AppAssets.svg.filter),
            ),
          )
        ],
      ),
    );
  }

  Widget tabBar(context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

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
                      color: tabs[i] == v ? colors.secondary : colors.onPrimary,
                      border: Border.all(
                        color: tabs[i] == v
                            ? colors.onInverseSurface.withOpacity(0.2)
                            : colors.outline,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colors.surface.withOpacity(0.1),
                          offset: const Offset(0, 4),
                          blurRadius: 20,
                        ),
                      ]),
                  child: Center(
                    child: Text(
                      tabs[i],
                      style: textStyles.titleMedium?.copyWith(
                        color: tabs[i] == v ? colors.onPrimary : colors.outline,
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

  Widget searchResultUi(context) {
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
