// ignore_for_file: unused_local_variable

import 'package:highlight/features/business/business_job_alert_fragment/provider/job_alert_fragment_provider.dart';
import 'package:highlight/features/business/home/provider/business_main_home_provider.dart';
import 'package:highlight/resources/basic_export.dart';

class JobAlertFragmentView extends ConsumerStatefulWidget {
  const JobAlertFragmentView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _JobAlertFragmentViewState();
}

class _JobAlertFragmentViewState extends ConsumerState<JobAlertFragmentView>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final List<String> tabs = [
    'All Requests',
    'Accepted',
    'WaitList',
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    Future.microtask(() {
      ref.read(businessJobProviderr.notifier).getJobsAlert('APPLIED');
    });
  }

  @override
  Widget build(BuildContext context) {
    final initialIndex = ref.watch(jobAlerProvider);
    final jobsalertProvider = ref.watch(businessJobProviderr);
    final jobsalertController = ref.read(businessJobProviderr.notifier);
    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialIndex,
      animationDuration: const Duration(milliseconds: 300),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(1.sw, 97.h),
          child: Padding(
            padding: 35.h.topPad(),
            child: CustomTabBar.detault(
              onTap: (index) {
                if (index == 0) {
                  jobsalertProvider.allJobAlerts.clear();
                  jobsalertController.getJobsAlert('APPLIED');
                } else if (index == 1) {
                  jobsalertProvider.allJobAlerts.clear();
     
                  jobsalertController.getJobsAlert('HIRED');
                } else if (index == 2) {
                  jobsalertProvider.allJobAlerts.clear();
                  jobsalertController.getJobsAlert('WAIT_LISTED');
                }
              },
              context,
              tabs,
              tabController: tabController,
            ),
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: List.generate(
            tabs.length,
            (i) => jobsalertProvider.loading
                ? G.loadingWidget(context)
                : buildTabUi(context, i, jobsalertProvider.allJobAlerts),
          ),
        ),
      ),
    );
  }

  Widget buildTabUi(BuildContext context, int index, jobsAlertData) {
    final statusOptions = [
      'none',
      'accepted',
      'waiting',
    ];

    return
      Consumer(builder: (context, WidgetRef ref, child) {
     final jobsalertController = ref.read(businessJobProviderr.notifier);
     return
    
     ListView.separated(
        padding: [20.h, 24.w].symetricPad(),
        itemBuilder: (_, i) =>
           
           jobsAlertData.isEmpty?
           Container():

            CustomCard.businessJobRequest(context, statusOptions[index],
                onMessage: () {
                  Navigator.pushNamed(context, RouteName.businessSingleChat)
                      .whenComplete(() => ref
                          .read(businessMainHomeProvider.notifier)
                          .setIndex(3));
                },
                onWait: (){
                  var data = {
                     'status' : 'WAIT_LISTED'
                  };

                   jobsalertController.changeApplicationStatus(data, jobsAlertData[i]['id']).then((value){
                    tabController.animateTo(2);
                     jobsalertController.getJobsAlert('WAIT_LISTED');
                   });

                } ,
                onAccept: (){
                  var data = {
                     'status' : 'HIRED'
                  };
                   jobsalertController.changeApplicationStatus(data, jobsAlertData[i]['id']).then((value){
                    tabController.animateTo(1);
                      jobsalertController.getJobsAlert('HIRED');

                   });
                },
                onReject: (){
                    var data = {
                     'status' : 'REJECTED'
                  };
                  jobsalertController.changeApplicationStatus(data,  jobsAlertData[i]['id']);
                },
                
                
                jobAlertData:  jobsAlertData[i]),
        separatorBuilder: (_, i) => G.divider(
              context,
              h: 32.h,
            ),
        itemCount: jobsAlertData.length);});
  }
}
