import 'package:highlight/resources/basic_export.dart';

class SearchAthleteView extends StatelessWidget {
  const SearchAthleteView({super.key});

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
}
