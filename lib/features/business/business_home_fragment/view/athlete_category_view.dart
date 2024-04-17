import 'package:highlight/resources/basic_export.dart';

class AthleteCategoryView extends StatelessWidget {
  final String category;
  const AthleteCategoryView({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: category,
      ),
      body: Column(
        children: [
          CustomTiles.searchTile(
            context,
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
