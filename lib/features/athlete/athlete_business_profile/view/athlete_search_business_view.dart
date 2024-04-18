import 'package:highlight/resources/basic_export.dart';

class AthleteSearchBusinessView extends ConsumerWidget {
  const AthleteSearchBusinessView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.search,
        titleColor: context.primary,
      ),
      body: Column(
        children: [
          30.h.verticalSpace,
          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              child: SearchFilterField(hint: AppStrings.searchHint)),
          30.h.verticalSpace,
          searchResultUi(context),
        ],
      ),
    );
  }

  Widget searchResultUi(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          resultByCategory(context, AppStrings.premiumBusinesses),
          16.h.verticalSpace,
          resultByCategory(context, AppStrings.myfavorites),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 15.h,
            ),
            child: Text(
              AppStrings.all,
              style: context.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...List.generate(
            3,
            (i) => Column(
              children: [
                CustomCard.businessProfileSuggestion(
                  context,
                  premium: i.isEven,
                  showDetail: true,
                ),
                16.h.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget resultByCategory(BuildContext context, String category) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: context.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              InkWell(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteName.athleteBusinessByCategory,
                  arguments: MyArguments(
                    data: category,
                  ),
                ),
                child: Text(
                  AppStrings.viewAll,
                  style: context.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor: context.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 145.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 13.h,
            ),
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i) => CustomCard.businessProfileSuggestion(
              context,
              premium: category.toLowerCase().contains('premium'),
              showDetail: true,
            ),
            separatorBuilder: (_, i) => 10.w.horizontalSpace,
            itemCount: 3,
          ),
        )
      ],
    );
  }
}
