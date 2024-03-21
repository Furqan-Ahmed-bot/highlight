import 'package:highlight/resources/basic_export.dart';

class AthleteBusinessByCategoryView extends StatelessWidget {
  final String category;
  const AthleteBusinessByCategoryView({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: CustomAppBar.auth(
        context,
        title: category,
        titleColor: colors.primary,
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 30.h,
        ),
        scrollDirection: Axis.vertical,
        itemBuilder: (_, i) => CustomCard.businessProfileSuggestion(
          context,
          premium: category.toLowerCase().contains('premium') ? true : i.isEven,
        ),
        separatorBuilder: (_, i) => 16.h.verticalSpace,
        itemCount: 10,
      ),
    );
  }
}
