import 'package:highlight/resources/basic_export.dart';

import '../provider/athlete_search_business_provider.dart';

class AthleteBusinessByCategoryView extends ConsumerStatefulWidget {
  final String category;
  const AthleteBusinessByCategoryView({
    super.key,
    required this.category,
  });

  @override
  ConsumerState<AthleteBusinessByCategoryView> createState() => _AthleteBusinessByCategoryViewState();
}

class _AthleteBusinessByCategoryViewState extends ConsumerState<AthleteBusinessByCategoryView> {

  
    @override
  void initState() {
      Future.microtask(() {
      ref.read(athleteSearchBusinessProvider.notifier).getFavoriteBusiness();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
      final getAllBusiness = ref.watch(athleteSearchBusinessProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: widget.category,
        titleColor: context.primary,
      ),
      body:
      
       getAllBusiness.loading?
        Center(child: Utils.spinkit):
       ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 30.h,
        ),
        scrollDirection: Axis.vertical,
        itemBuilder: (_, i) => CustomCard.businessProfileSuggestion(
          context,
          showDetail: true,
          premium: widget.category.toLowerCase().contains('premium') ? true : i.isEven,
          bussinessinfo: getAllBusiness.favoriteBusinesses[i]
        ),
        separatorBuilder: (_, i) => 16.h.verticalSpace,
        itemCount: getAllBusiness.favoriteBusinesses.length,
      ),
    );
  }
}
