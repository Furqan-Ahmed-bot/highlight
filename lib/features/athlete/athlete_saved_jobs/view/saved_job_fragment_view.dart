import 'package:highlight/features/athlete/athlete_saved_jobs/provider/athlete_saved_jobs_provider.dart';
import 'package:highlight/resources/basic_export.dart';

import '../../athlete_home_fragment/provider/athlete_home_provider.dart';

class AthleteSavedJobFragmentView extends ConsumerStatefulWidget {
  const AthleteSavedJobFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AthleteSavedJobFragmentViewState();
}

class _AthleteSavedJobFragmentViewState
    extends ConsumerState<AthleteSavedJobFragmentView> {
  @override
  void initState() {
    super.initState();
      Future.microtask(() {
      ref.read(athleteHomeProviderNotifier.notifier).getSavedJobs();
    });

    savedJobsProvider = FutureProvider<List<JobModel>>(
      (ref) => ref.read(athleteSavedJobServiceProvider).getSavedJobs(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final savedJobs = ref.watch(savedJobsProvider!);
    final getsavedjobs = ref.watch(athleteHomeProviderNotifier);

    return  
     getsavedjobs.loading?
     G.loadingWidget(context):
    buildSavedJobsUi(context, getsavedjobs.savedJobs);

    
  }

  Widget buildSavedJobsUi(BuildContext context, jobs) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 38.h, horizontal: 0.055.sw),
      itemBuilder: (_, i) => CustomCard.savedJob(context, savedJobsdata: jobs[i]),
      separatorBuilder: (_, i) => G.divider(context, h: 32.h),
      itemCount: jobs.length,
    );
  }
}
