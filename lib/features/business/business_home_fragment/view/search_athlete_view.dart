import 'package:highlight/resources/basic_export.dart';

class SearchAthleteView extends StatelessWidget {
  SearchAthleteView({super.key});

  ValueNotifier<String?> currentTab = ValueNotifier(null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: AppStrings.search,
      ),
      body: Column(
        children: [
          30.h.verticalSpace,
          CustomTiles.searchTile(
            context,
            padding: 24.w.horizontalPad(),
            onFilterTap: () => CustomBottomSheet.filterSheetforBusiness(
              context,
            ),
          ),
          tabBar(context),
          Expanded(
            child: ListView.separated(
              padding: 24.w.horizontalPad(),
              itemCount: 5,
              itemBuilder: (_, i) => CustomTiles.athleteSuggestion(context),
              separatorBuilder: (_, i) => G.divider(
                context,
                h: 32.h,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget tabBar(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        padding: [20.h, 24.w].symetricPad(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => ValueListenableBuilder(
            valueListenable: currentTab,
            builder: (_, v, c) {
              return InkWell(
                onTap: () =>
                    currentTab.value = AppStrings.athleticsCategories[i],
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7.r),
                      color: AppStrings.athleticsCategories[i] == v
                          ? context.secondary
                          : context.onPrimary,
                      border: Border.all(
                        color: AppStrings.athleticsCategories[i] == v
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
                      AppStrings.athleticsCategories[i],
                      style: context.titleMedium.copyWith(
                        color: AppStrings.athleticsCategories[i] == v
                            ? context.onPrimary
                            : context.outline,
                      ),
                    ),
                  ),
                ),
              );
            }),
        separatorBuilder: (_, i) => 12.w.horizontalSpace,
        itemCount: AppStrings.athleticsCategories.length,
      ),
    );
  }
}
