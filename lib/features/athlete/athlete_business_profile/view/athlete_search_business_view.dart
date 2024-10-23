// ignore_for_file: unused_local_variable, non_constant_identifier_names

import 'package:highlight/resources/basic_export.dart';

import '../provider/athlete_search_business_provider.dart';

class AthleteSearchBusinessView extends ConsumerStatefulWidget {
  const AthleteSearchBusinessView({super.key});

  @override
  ConsumerState<AthleteSearchBusinessView> createState() =>
      _AthleteSearchBusinessViewState();
}

class _AthleteSearchBusinessViewState
    extends ConsumerState<AthleteSearchBusinessView> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(athleteSearchBusinessProvider.notifier).getAllBusinesses();
      ref.read(athleteSearchBusinessProvider).combineFilteredBusiness = [];
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final getAllBusiness = ref.watch(athleteSearchBusinessProvider);
    final businessProvider = ref.watch(athleteSearchBusinessProvider.notifier);

    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.search,
        titleColor: context.primary,
      ),
      body: getAllBusiness.loading
          ? Center(child: Utils.spinkit)
          : Column(
              children: [
                30.h.verticalSpace,
                Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                    ),
                    child: SearchFilterField(
                      hint: AppStrings.searchHint,
                      onChanged: (value) {
                        businessProvider.searchFilteredJobs(value);
                      },
                    )),
                30.h.verticalSpace,
                searchResultUi(
                    context,
                    getAllBusiness.allBusinesses,
                    getAllBusiness.favoriteBusinesses,
                    getAllBusiness.premiumBusinesses,
                    getAllBusiness.combineFilteredBusiness),
              ],
            ),
    );
  }
}

Widget searchResultUi(BuildContext context, AllBussinessData,
    FavoriteBussinessData, PremiumBusinessData, combineFilteredBusiness) {
  return Expanded(
    child: ListView(
      children: [
        if (combineFilteredBusiness.contains('*'))
          ...[]
        else if (combineFilteredBusiness.isNotEmpty) ...[
          resultByCategory(context, '', combineFilteredBusiness),
        ] else ...[
          PremiumBusinessData.isEmpty
              ? Container()
              : resultByCategory(
                  context, AppStrings.premiumBusinesses, PremiumBusinessData),
          16.h.verticalSpace,
          FavoriteBussinessData.isEmpty
              ? Container()
              : resultByCategory(
                  context, AppStrings.myfavorites, FavoriteBussinessData),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 15.h,
            ),
            child: Text(
              AppStrings.all,
              style: context.labelLarge.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (AllBussinessData.isEmpty) ...[
            Container()
          ] else ...[
            ...List.generate(
              AllBussinessData.length,
              (i) => Column(
                children: [
                  CustomCard.businessProfileSuggestion(context,
                      premium: i.isEven,
                      showDetail: true,
                      bussinessinfo: AllBussinessData[i]),
                  16.h.verticalSpace,
                ],
              ),
            ),
          ],
        ],
      ],
    ),
  );
}

Widget resultByCategory(BuildContext context, String category, data) {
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
              style: context.labelLarge.copyWith(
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
                style: context.bodySmall.copyWith(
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
          itemBuilder: (_, i) => CustomCard.businessProfileSuggestion(context,
              premium: category.toLowerCase().contains('premium'),
              showDetail: true,
              bussinessinfo: data[i]),
          separatorBuilder: (_, i) => 10.w.horizontalSpace,
          itemCount: data.length,
        ),
      )
    ],
  );
}
