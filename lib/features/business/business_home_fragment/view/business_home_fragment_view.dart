import 'package:highlight/resources/basic_export.dart';

class BusinessHomeFragmentView extends StatelessWidget {
  BusinessHomeFragmentView({super.key});
  static List<String> athleticsCategories = [
    'New',
    'Popular',
    'All',
    'Regional Athletes',
    'University Athletes',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTiles.searchTile(
          context,
          onFilterTap: () => CustomBottomSheet.filterSheetforBusiness(
            context,
            onApply: () => Navigator.popAndPushNamed(
              context,
              RouteName.searchAthlete,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: athleticsCategories.length,
            itemBuilder: (_, i) => showAthletesByCategories(
              _,
              athleticsCategories[i],
            ),
            separatorBuilder: (_, i) => 10.h.verticalSpace,
          ),
        ),
      ],
    );
  }

  Widget showAthletesByCategories(BuildContext context, String category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        G
            .viewAllBar(
              context,
              label: category,
              onTap: () => Navigator.pushNamed(
                context,
                RouteName.athleteCategory,
                arguments: MyArguments(
                  data: category,
                ),
              ),
            )
            .horizontalPad(24.w),
        SizedBox(
          height: 250.h,
          child: ListView.separated(
            padding: [20.h, 24.w].symetricPad(),
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i) => CustomCard.athleteSuggestion(context),
            separatorBuilder: (_, i) => 12.w.horizontalSpace,
            itemCount: 5,
          ),
        ),
      ],
    );
  }
}
