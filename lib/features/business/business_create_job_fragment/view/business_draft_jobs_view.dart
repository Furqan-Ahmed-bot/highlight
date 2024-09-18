import 'package:highlight/resources/basic_export.dart';

import '../provider/business_job_provider.dart';

class BusinessDraftJobsView extends ConsumerWidget {
  const BusinessDraftJobsView({super.key});

  @override
  Widget build(BuildContext context , WidgetRef ref) {
       final jobsProvider = ref.watch(jobsFutureProvider);
    return Scaffold(
      appBar: CustomAppBar.primary(
        context,
        title: AppStrings.draftJobs,
      ),
      body:
        jobsProvider.when(data: (data)=>  ListView.separated(
        padding: [34.h, 24.w].symetricPad(),
        itemBuilder: (_, i) => CustomCard.draftJob(context , data['Draft'][i]),
        separatorBuilder: (_, i) => G.divider(
          context,
          h: 32.h,
          color: context.outline.withOpacity(0.5),
        ),
        itemCount: data['Draft'].length,
      ), error: (error, stackTrace) => Center(
            child: Text(
              error.toString(),
            ),
          ), loading: () => Center(
            child: Utils.spinkitCircle(
              size: 50,
            ),
          ),)
      
      
 
    );
  }
}
