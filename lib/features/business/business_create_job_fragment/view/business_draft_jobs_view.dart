import 'package:highlight/resources/basic_export.dart';

class BusinessDraftJobsView extends StatelessWidget {
  const BusinessDraftJobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.draftJobs,
      ),
      body: ListView.separated(
        padding: [34.h, 24.w].symetricPad(),
        itemBuilder: (_, i) => CustomCard.draftJob(context),
        separatorBuilder: (_, i) => G.divider(
          context,
          h: 32.h,
          color: context.outline.withOpacity(0.5),
        ),
        itemCount: 2,
      ),
    );
  }
}
