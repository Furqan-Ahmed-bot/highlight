// ignore_for_file: must_be_immutable, prefer_const_constructors, prefer_const_constructors_in_immutables, non_constant_identifier_names

import 'package:highlight/resources/basic_export.dart';

import '../provder/business_home_provider.dart';

class SearchAthleteView extends ConsumerStatefulWidget {
  SearchAthleteView({super.key});

  static List<String> athleticsCategories = [
    'All',
    'New',
    'Popular',
    'Regional Athletes',
    'University Athletes',
  ];

  @override
  ConsumerState<SearchAthleteView> createState() => _SearchAthleteViewState();
}

class _SearchAthleteViewState extends ConsumerState<SearchAthleteView> {
  final TextEditingController searchController = TextEditingController();

  ValueNotifier<String?> currentTab = ValueNotifier('All');
  final FocusNode focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final getFilteredAthletes = ref.watch(businessHomeProvider);
    final FilteredAthletesController = ref.read(businessHomeProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.search,
      ),
      body: Column(
        children: [
          30.h.verticalSpace,
          // CustomTiles.searchTile(context,
          //     padding: 24.w.horizontalPad(), onFilterTap: () {}),

          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              child: SearchFilterField(
                focueNode: focus,
                controller: searchController,
                hint: AppStrings.searchHint,
                onChanged: (value) {
                  FilteredAthletesController.searchFilteredAthlete(
                      searchController.text);
                },
              )),
          // tabBar(context),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: getFilteredAthletes.loading
                ? Center(child: Utils.spinkit)
                : ListView.separated(
                    padding: 24.w.horizontalPad(),
                    itemCount: getFilteredAthletes.allAthelete.length,
                    itemBuilder: (_, i) => CustomTiles.athleteSuggestion(
                        context, getFilteredAthletes.allAthelete[i]),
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
                    currentTab.value = SearchAthleteView.athleticsCategories[i],
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                  ),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7.r),
                      color: SearchAthleteView.athleticsCategories[i] == v
                          ? context.secondary
                          : context.onPrimary,
                      border: Border.all(
                        color: SearchAthleteView.athleticsCategories[i] == v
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
                      SearchAthleteView.athleticsCategories[i],
                      style: context.titleMedium.copyWith(
                        color: SearchAthleteView.athleticsCategories[i] == v
                            ? context.onPrimary
                            : context.outline,
                      ),
                    ),
                  ),
                ),
              );
            }),
        separatorBuilder: (_, i) => 12.w.horizontalSpace,
        itemCount: SearchAthleteView.athleticsCategories.length,
      ),
    );
  }
}
