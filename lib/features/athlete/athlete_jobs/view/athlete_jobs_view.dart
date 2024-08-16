// ignore_for_file: must_be_immutable

import 'package:highlight/resources/basic_export.dart';

import '../provider/athelete_job_provider.dart';

class AthleteJobsView extends ConsumerStatefulWidget {
  AthleteJobsView({super.key});

  @override
  ConsumerState<AthleteJobsView> createState() => _AthleteJobsViewState();
}

class _AthleteJobsViewState extends ConsumerState<AthleteJobsView> {

  
   @override
  void initState() {
   Future.microtask(() {
      ref.read(atheleteJobProvider.notifier).getAppliedJobs();
    });
    super.initState();
  }

  final List<String> tabs = [
    'applied',
    'open',
    'closed',
  ];

  ValueNotifier<String> currentTab = ValueNotifier('applied');

  @override
  Widget build(BuildContext context) {
     final Jobs = ref.watch(atheleteJobProvider);
    return DefaultTabController(
      initialIndex: 0,
      length: tabs.length,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: CustomAppBar.primary(
          context,
          title: AppStrings.jobs,
          bottom: CustomTabBar.detault(
            context,
            tabs,
            onTap: (index) { 

            if(index == 0){
                   ref.read(atheleteJobProvider.notifier).getAppliedJobs();                
              }
             else if(index == 1){
                 ref.read(atheleteJobProvider.notifier).getOngoingJobs();
              }
              else if(index == 2){
                 ref.read(atheleteJobProvider.notifier).getCanceledJobs();
              }
              G.Log(index);
            },
          ),
        ),
        body: TabBarView(
          children: List.generate(
            tabs.length,
            (i) => 
            Jobs.loading?
           Utils.spinkit:
            buildJobsUI(context,
            Jobs.appliedJobs, 
             
            status: tabs[i]),
          ),
        ),
      ),
    );
  }

  // Widget buildJobsUI(context, String currentTab) {
  Widget buildJobsUI(BuildContext context,  jobsdata, {String? status} ) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
        vertical: 20.h,
      ),
      itemBuilder: (_, i) => CustomCard.athleteMyJob(
        context,
        id: i.toString(),
        status: status,
        jobdata: jobsdata[i]
      ),
      separatorBuilder: (_, i) => 20.h.verticalSpace,
      itemCount: jobsdata.length,
    );
  }
}
