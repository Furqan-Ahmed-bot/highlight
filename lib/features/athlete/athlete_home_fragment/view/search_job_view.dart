// ignore_for_file: prefer_const_constructors

import 'package:highlight/resources/basic_export.dart';

import '../provider/athlete_home_provider.dart';

class SearchJobView extends ConsumerWidget {
   SearchJobView({super.key});
  

   final searchController =   TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
     final jobsController = ref.read(athleteHomeProviderNotifier.notifier);
       final getjobs = ref.watch(athleteHomeProviderNotifier);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.search,
        titleColor: context.primary,
      ),
      body: 
       getjobs.loading?
       Center(
        child: G.loadingWidget(context),
       ):
      Column(
        children: [
          30.h.verticalSpace,
          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ),
              child: SearchFilterField(
                controller: searchController,
                hint: AppStrings.searchHint , onChanged: (value){
                  jobsController.searchFilteredJobs(searchController.text);

              },)),
          30.h.verticalSpace,
          searchResultUi(context , getjobs.filteredJobs),
        ],
      ),
    );
  }

  Widget searchResultUi(BuildContext context , jobdata) {
    return Expanded(
      child: ListView(
        children: [
          
          ...List.generate(
            jobdata.length,
            (i) => Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: CustomCard.postJob(context, jobData: jobdata[i]),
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
