import 'package:highlight/resources/basic_export.dart';

import '../provder/business_home_provider.dart';

class AthleteCategoryView extends ConsumerStatefulWidget {
  final String category;
  const AthleteCategoryView({super.key, required this.category});

  @override
  ConsumerState<AthleteCategoryView> createState() =>
      _AthleteCategoryViewState();
}

class _AthleteCategoryViewState extends ConsumerState<AthleteCategoryView> {
  @override
  void initState() {
    Future.microtask(() {
      if (widget.category == 'All') {
        ref.read(businessHomeProvider.notifier).getAllAthleteData(true);
      } else if (widget.category == 'New') {
        ref.read(businessHomeProvider.notifier).getNewAthleteData(true);
      } else if (widget.category == 'Popular') {
        ref.read(businessHomeProvider.notifier).getPopularAthleteData(true);
      } else if (widget.category == 'Regional') {
        ref.read(businessHomeProvider.notifier).getRegionalAthleteData(true);
      } else if (widget.category == 'University') {
        ref.read(businessHomeProvider.notifier).getUniversityAthleteData(true);
      }
    });

    super.initState();
  }

  final searchController = TextEditingController();
  final FocusNode focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final getAllAthletes = ref.watch(businessHomeProvider);
    final getAllAthletesController = ref.read(businessHomeProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: widget.category,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
            ),
            child: SearchFilterField(
              controller: searchController,
              hint: AppStrings.searchHint,
              focueNode: focus,
              onChanged: (value) {
                getAllAthletesController
                    .searchAllAthlete(searchController.text);
              },
            ),
          ),
          getAllAthletes.loading
              ? Utils.spinkit
              : Expanded(
                  child: ListView.separated(
                    padding: 24.w.horizontalPad(),
                    itemCount: getAllAthletes.allAthelete.length,
                    itemBuilder: (_, i) => CustomTiles.athleteSuggestion(
                        context, getAllAthletes.allAthelete[i]),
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
